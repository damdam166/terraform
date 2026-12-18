# modules/misc/main.tf
terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.111"
    }
  }
}

provider "proxmox" {
  endpoint  = var.proxmox_api_endpoint
  api_token = var.proxmox_api_token
  insecure  = true

  ssh {
    agent    = false
    username = var.proxmox_ssh_username
  }
}

# ------------------------------------------------------------
# Misc VMs (agents, gitea‑runners, sandboxes) via bpg/proxmox
# Uses proxmox_virtual_environment_vm (legacy VM resource).
# ------------------------------------------------------------

resource "proxmox_virtual_environment_vm" "generic-vm" {
  name      = var.vm_vm_name
  node_name = var.vm_node_name
  vm_id     = var.vm_vm_id

  clone {
    vm_id = var.vm_template_vm_id
    full  = var.vm_clone_full
  }

  cpu {
    cores = var.vm_cpu_cores
    type  = var.vm_cpu_type
  }

  memory {
    dedicated = var.vm_memory_dedicated
  }

  disk {
    datastore_id = var.vm_disk_datastore_id
    interface    = var.vm_disk_interface
    size         = var.vm_disk_size
  }

  network_device {
    bridge  = var.vm_network_bridge
    vlan_id = var.vm_network_vlan_tag
  }

  agent {
    enabled = var.vm_agent_enabled
    timeout = var.vm_agent_timeout
  }

  initialization {
    ip_config {
      ipv4 {
        address = var.vm_ipv4_address
        gateway = var.vm_ip_gateway
      }
    }

    # user_account {
    #   username = var.vm_user_account_username
    #   keys     = var.vm_user_account_keys
    # }
  }
}
