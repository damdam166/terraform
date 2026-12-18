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

variable "vm_vm_name" { type = string }
variable "vm_node_name" { type = string }
variable "vm_vm_id" { type = number }

variable "vm_template_vm_id" { type = number }
variable "vm_clone_full" { type = bool }

variable "vm_cpu_cores" { type = number }
variable "vm_cpu_type" { type = string }

variable "vm_memory_dedicated" { type = number }

variable "vm_disk_datastore_id" { type = string }
variable "vm_disk_interface" { type = string }
variable "vm_disk_size" { type = number }

variable "vm_network_bridge" { type = string }
variable "vm_network_vlan_tag" { type = number }

variable "vm_agent_enabled" { type = bool }
variable "vm_agent_timeout" { type = string }

variable "vm_ipv4_address" { type = string }
variable "vm_ip_gateway" { type = string }

# variable "vm_user_account_username" { type = string }
# variable "vm_user_account_keys" { type = list(string) }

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

