# modules/misc/main.tf
# ------------------------------------------------------------
# Misc VMs (agents, gitea‑runners, sandboxes) via bpg/proxmox
# Uses proxmox_virtual_environment_vm (legacy VM resource).
# ------------------------------------------------------------

terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.111" # keep in sync with root versions.tf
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

resource "proxmox_virtual_environment_vm" "generic" {
  name      = var.vm_name
  node_name = var.node_name
  vm_id     = var.vm_id

  clone {
    vm_id = var.template_vm_id
    full  = var.clone_full
  }

  cpu {
    cores = var.cpu_cores
    type  = var.cpu_type
  }

  memory {
    dedicated = var.memory_dedicated
  }

  disk {
    datastore_id = var.disk_datastore_id
    interface    = var.disk_interface
    size         = var.disk_size
  }

  network_device {
    bridge = var.network_bridge
    vlan_id = var.network_vlan_tag
  }

  agent {
    enabled = var.agent_enabled
    timeout = var.agent_timeout
  }

  initialization {
    ip_config {
      ipv4 {
        address = var.ipv4_address
        gateway = var.ip_gateway
      }
    }

    # user_account {
    #   username = var.user_account_username
    #   keys     = var.user_account_keys
    # }
  }
}
