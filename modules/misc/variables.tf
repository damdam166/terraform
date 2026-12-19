# modules/misc/variables.tf
# ------------------------------------------------------------
# Proxmox.
# ------------------------------------------------------------

variable "proxmox_api_endpoint" { type = string }

variable "proxmox_api_token" {
  type      = string
  sensitive = true
}

variable "proxmox_ssh_username" { type = string }

# ------------------------------------------------------------
# a VM resource (cloning).
# ------------------------------------------------------------

variable "nodes" {
  description = "List of nodes and their configurations."
  type = list(object({
    vm_vm_name   = string
    vm_node_name = string
    vm_vm_id     = number

    vm_template_vm_id = string
    vm_clone_full     = string

    vm_cpu_cores = number
    vm_cpu_type  = string

    vm_memory_dedicated = number

    vm_disk_datastore_id = string
    vm_disk_interface    = string
    vm_disk_size         = number

    vm_network_bridge   = string
    vm_network_vlan_tag = number

    vm_agent_enabled = bool
    vm_agent_timeout = string

    vm_ipv4_address = string
    vm_ip_gateway   = string

    vm_dns_servers = list(string)

    # vm_user_account_username = string
    # vm_user_account_keys = list(string)
  }))
}

# ------------------------------------------------------------
# Just in case if someday I need an LXC container.
# ------------------------------------------------------------

# variable "lxc_node_name" { type = string }
# variable "lxc_vm_id" { type = number }

# variable "lxc_template_file_id" { type = string }
# variable "lxc_os_type" { type = string }

# variable "lxc_cpu_cores" { type = number }

# variable "lxc_memory_dedicated" { type = number }

# variable "lxc_disk_datastore_id" { type = string }
# variable "lxc_disk_size" { type = number }

# variable "lxc_network_interface_name" { type = string }
# variable "lxc_network_bridge" { type = string }
# variable "lxc_network_vlan_tag" { type = number }

# variable "lxc_hostname" { type = string }

# variable "lxc_ipv4_address" { type = string }
# variable "lxc_ip_gateway" { type = string }

# variable "lxc_user_account_keys" { type = list(string) }

# variable "lxc_unprivileged" { type = bool }

# variable "lxc_features_nesting" { default = false }

