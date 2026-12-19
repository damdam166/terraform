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
