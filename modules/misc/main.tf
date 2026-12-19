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
  for_each = { for node in var.nodes : node.vm_vm_name => node }

  name      = each.value.vm_vm_name
  node_name = each.value.vm_node_name
  vm_id     = each.value.vm_vm_id

  clone {
    vm_id = each.value.vm_template_vm_id
    full  = each.value.vm_clone_full
  }

  cpu {
    cores = each.value.vm_cpu_cores
    type  = each.value.vm_cpu_type
  }

  memory {
    dedicated = each.value.vm_memory_dedicated
  }

  disk {
    datastore_id = each.value.vm_disk_datastore_id
    interface    = each.value.vm_disk_interface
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
    #   username = each.value.vm_user_account_username
    #   keys     = each.value.vm_user_account_keys
    # }
  }
}
