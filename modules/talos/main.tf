# modules/talos/main.tf
# ===========================================================================
# Talos cluster.
# ===========================================================================

terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.111"
    }
    talos = {
      source  = "siderolabs/talos"
      version = "0.10.1"
    }
  }
}

provider "proxmox" {
  endpoint  = var.proxmox_api_endpoint
  api_token = var.proxmox_api_token
  insecure  = true

  ssh {
    agent       = true
    username    = var.proxmox_ssh_username
    private_key = file(var.proxmox_ssh_private_key_file)
  }
}

# provider "talos" {}

# ---------------------------------------------------------------------------
# Downloading the Talos image on every Proxmox node.
# ---------------------------------------------------------------------------

resource "proxmox_download_file" "talos_image" {
  for_each = { for node in var.nodes : node.vm_node_name => node... }

  content_type            = "iso"
  datastore_id            = each.value[0].vm_image_target_datastore_id
  node_name               = each.value[0].vm_node_name
  url                     = "https://factory.talos.dev/image/${var.talos_image_factory_id}/v${var.talos_version}/nocloud-amd64.raw.xz"
  decompression_algorithm = "zst"
  file_name               = "talos-v${var.talos_version}-nocloud-amd64.iso"
  overwrite               = false
}

# ---------------------------------------------------------------------------
# VM Creation.
# ---------------------------------------------------------------------------

resource "proxmox_virtual_environment_vm" "talos" {
  for_each = { for node in var.nodes : node.vm_vm_name => node }

  name      = each.value.vm_vm_name
  node_name = each.value.vm_node_name
  vm_id     = each.value.vm_vm_id
  tags      = each.value.vm_tags

  on_boot         = each.value.vm_on_boot
  stop_on_destroy = each.value.vm_stop_on_destroy

  cpu {
    cores = each.value.vm_cpu_cores
    type  = each.value.vm_cpu_type
  }

  memory {
    dedicated = each.value.vm_memory_dedicated
  }

  disk {
    datastore_id = each.value.vm_disk_datastore_id
    file_id      = proxmox_download_file.talos_image[each.value.vm_node_name].id
    interface    = each.value.vm_disk_interface
    iothread     = true
    discard      = "on"
    size         = each.value.vm_disk_size
  }

  network_device {
    bridge  = each.value.vm_network_bridge
    vlan_id = each.value.vm_network_vlan_tag
  }

  agent {
    enabled = each.value.vm_agent_enabled
    timeout = each.value.vm_agent_timeout
  }

  initialization {
    ip_config {
      ipv4 {
        address = each.value.vm_ipv4_address
        gateway = each.value.vm_ip_gateway
      }
    }

    dns {
      servers = each.value.vm_dns_servers
    }

    # user_account {
    #   username = var.initialization_user_account_username
    #   keys     = var.initialization_user_account_keys
    # }
  }
}

# ---------------------------------------------------------------------------
# Cluster config.
# ---------------------------------------------------------------------------

locals {
  node_ips         = [for node in var.nodes : split("/", node.vm_ipv4_address)[0]]
  cluster_endpoint = "https://${var.talos_cluster_vip}:6443"
}

resource "talos_machine_secrets" "machine_secrets" {
  talos_version = var.talos_version
}

data "talos_client_configuration" "client_config" {
  cluster_name         = var.talos_cluster_name
  client_configuration = talos_machine_secrets.machine_secrets.client_configuration
  endpoints            = [local.cluster_endpoint]
  nodes                = local.node_ips
}

# ---------------------------------------------------------------------------
# Control Plane config.
# ---------------------------------------------------------------------------

locals {
  node_ips_control_plane = var.talos_node_ips_control_plane
}

data "talos_machine_configuration" "machine_config_control_plane" {
  cluster_endpoint = local.cluster_endpoint
  cluster_name     = var.talos_cluster_name
  machine_secrets  = talos_machine_secrets.machine_secrets.machine_secrets
  machine_type     = "controlplane"

  config_patches = [
    yamlencode({
      cluster = {
        allowSchedulingOnControlPlanes = true # Allow a control plane to work.
      }
    }),

    yamlencode({
      machine = {
        install = {
          disk  = "/dev/vda" # virtio0 disk
          image = "factory.talos.dev/installer/${var.talos_image_factory_id}:v${var.talos_version}"
        }
      }
    }),

    yamlencode({
      machine = {
        network = {
          interfaces = [{
            interface = "eth0"
            vip = {
              ip = var.talos_cluster_vip
            }
          }]
        }
      }
    }),

    # Disables the Flannel, the default CNI for Talos
    yamlencode({
      cluster = {
        network = {
          cni = {
            name = "none"
          }
        }
      }
    }),

    # Disables kube-proxy, the default proxy service
    yamlencode({
      cluster = {
        proxy = {
          disabled = true
        }
      }
    }),
  ]

  kubernetes_version = "v${var.talos_kubernetes_version}"
  talos_version      = var.talos_version
}

resource "talos_machine_configuration_apply" "machine_config_control_plane" {
  for_each = toset(local.node_ips_control_plane)

  depends_on                  = [proxmox_virtual_environment_vm.talos]
  client_configuration        = talos_machine_secrets.machine_secrets.client_configuration
  machine_configuration_input = data.talos_machine_configuration.machine_config_control_plane.machine_configuration
  node                        = each.value
}

resource "talos_machine_bootstrap" "bootstrap_first_control_plane" {
  node                 = local.node_ips_control_plane[0]
  client_configuration = talos_machine_secrets.machine_secrets.client_configuration
  endpoint             = local.node_ips_control_plane[0]

  depends_on = [talos_machine_configuration_apply.machine_config_control_plane]
}

# ---------------------------------------------------------------------------
# Worker config.
# ---------------------------------------------------------------------------

locals {
  node_ips_workers = var.talos_node_ips_workers
}

data "talos_machine_configuration" "machine_worker" {
  cluster_endpoint   = local.cluster_endpoint
  cluster_name       = var.talos_cluster_name
  machine_secrets    = talos_machine_secrets.machine_secrets.machine_secrets
  machine_type       = "worker"
  config_patches     = []
  kubernetes_version = "v${var.talos_kubernetes_version}"
  talos_version      = var.talos_version
}

data "talos_machine_configuration" "machine_config_worker" {
  cluster_endpoint = local.cluster_endpoint
  cluster_name     = var.talos_cluster_name
  machine_secrets  = talos_machine_secrets.machine_secrets.machine_secrets
  machine_type     = "worker"

  config_patches = [
    yamlencode({
      machine = {
        install = {
          disk  = "/dev/vda" # virtio0 disk
          image = "factory.talos.dev/installer/${var.talos_image_factory_id}:v${var.talos_version}"
        }
      }
    }),

    # Disables the Flannel, the default CNI for Talos
    yamlencode({
      cluster = {
        network = {
          cni = {
            name = "none"
          }
        }
      }
    }),

    # Disables the Flannel, the default CNI for Talos
    yamlencode({
      cluster = {
        network = {
          cni = {
            name = "none"
          }
        }
      }
    }),
  ]

  kubernetes_version = "v${var.talos_kubernetes_version}"
  talos_version      = var.talos_version
}

resource "talos_machine_configuration_apply" "machine_config_worker" {
  for_each = toset(local.node_ips_workers)

  depends_on                  = [proxmox_virtual_environment_vm.talos, talos_machine_bootstrap.bootstrap_first_control_plane]
  client_configuration        = talos_machine_secrets.machine_secrets.client_configuration
  machine_configuration_input = data.talos_machine_configuration.machine_config_worker.machine_configuration
  node                        = each.value
}

