# ------------------------------------------------------------
# Proxmox.
# ------------------------------------------------------------

variable "proxmox_api_endpoint" { type = string }
variable "proxmox_api_token" { type = string }

# ------------------------------------------------------------
# a VM resource (cloning).
# ------------------------------------------------------------

variable "vm_name" { type = string }
variable "node_name" { type = string }
variable "vm_id" { type = number }

variable "template_vm_id" { type = number }
variable "clone_full" { type = bool }

variable "cpu_cores" { type = number }
variable "cpu_type" { type = string }

variable "memory_dedicated" { type = number }

variable "disk_datastore_id" { type = string }
variable "disk_interface" { type = string }
variable "disk_size" { type = number }

variable "network_bridge" { type = string }
variable "network_vlan_tag" { type = number }

variable "agent_enabled" { type = bool }
variable "agent_timeout" { type = string }

variable "ipv4_address" { type = string }
variable "ip_gateway" { type = string }

# variable "user_account_username" { type = string }
# variable "user_account_keys" { type = list(string) }

