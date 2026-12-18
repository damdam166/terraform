# modules/dns/variables.tf
# ------------------------------------------------------------
# Proxmox.
# ------------------------------------------------------------

variable "proxmox_api_endpoint" { type = string }
variable "proxmox_api_token" {
  type      = string
  sensitive = true
}

# ------------------------------------------------------------
# Bind9.
# ------------------------------------------------------------

variable "bind9_endpoint" { type = string }

variable "bind9_api_key" {
  type      = string
  sensitive = true
}

variable "bind9_zone_lan_a_records" { type = map(string) }
variable "bind9_zone_lan_cname_records" { type = list(string) }

variable "bind9_zone_mgmt_a_records" { type = map(string) }
variable "bind9_zone_mgmt_cname_records" { type = list(string) }

variable "bind9_zone_prod_a_records" { type = map(string) }
variable "bind9_zone_prod_cname_records" { type = list(string) }

# ------------------------------------------------------------
# An LXC for hosting the bind9-api service.
# ------------------------------------------------------------

variable "lxc_node_name" { type = string }
variable "lxc_vm_id" { type = number }

variable "lxc_template_file_id" { type = string }
variable "lxc_os_type" { type = string }

variable "lxc_cpu_cores" { type = number }

variable "lxc_memory_dedicated" { type = number }

variable "lxc_disk_datastore_id" { type = string }
variable "lxc_disk_size" { type = number }

variable "lxc_network_interface_name" { type = string }
variable "lxc_network_bridge" { type = string }
variable "lxc_network_vlan_tag" { type = number }

variable "lxc_hostname" { type = string }

variable "lxc_ipv4_address" { type = string }
variable "lxc_ip_gateway" { type = string }

variable "lxc_user_account_keys" { type = list(string) }

variable "lxc_unprivileged" { type = bool }

variable "lxc_features_nesting" { default = false }
