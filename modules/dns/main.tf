# modules/dns/main.tf
terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.111"
    }

    bind9 = {
      source  = "harutyundermenjyan/bind9"
      version = "~> 1.0"

    }
  }
}

provider "proxmox" {
  endpoint  = var.proxmox_api_endpoint
  api_token = var.proxmox_api_token
  insecure  = true

  ssh {
    agent    = false
    username = "root"
  }
}

provider "bind9" {
  endpoint = var.bind9_endpoint
  api_key  = var.bind9_api_key

  insecure = true
  timeout  = 30
}

# ------------------------------------------------------------
# An LXC for hosting the bind9-api service.
# ------------------------------------------------------------

resource "proxmox_virtual_environment_container" "generic-lxc" {
  node_name = var.lxc_node_name
  vm_id     = var.lxc_vm_id

  operating_system {
    template_file_id = var.lxc_template_file_id
    type             = var.lxc_os_type
  }

  cpu {
    cores = var.lxc_cpu_cores
  }

  memory {
    dedicated = var.lxc_memory_dedicated
  }

  disk {
    datastore_id = var.lxc_disk_datastore_id
    size         = var.lxc_disk_size
  }

  network_interface {
    name    = var.lxc_network_interface_name
    bridge  = var.lxc_network_bridge
    vlan_id = var.lxc_network_vlan_tag
  }

  initialization {
    hostname = var.lxc_hostname

    ip_config {
      ipv4 {
        address = var.lxc_ipv4_address
        gateway = var.lxc_ip_gateway
      }
    }

    user_account {
      keys = var.lxc_user_account_keys
    }
  }

  unprivileged = var.lxc_unprivileged

  features {
    nesting = var.lxc_features_nesting
  }
}
