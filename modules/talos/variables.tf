# modules/talos/variables.tf

# ---------------------------------------------------------------------------
# Proxmox.
# ---------------------------------------------------------------------------

variable "proxmox_api_endpoint" {
  type    = string
  default = "https://pve-01.mgmt.c4pt41nr3x.xyz:8006/"
}

variable "proxmox_api_token" {
  type      = string
  sensitive = true
  default   = "opentofu@pam!provider=your-api-token-secret"
}

variable "proxmox_ssh_username" { type = string }
variable "proxmox_ssh_private_key_file" { type = string }

# ---------------------------------------------------------------------------
# Talos.
# ---------------------------------------------------------------------------

# https://factory.talos.dev/?target=cloud&version=1.14.8&arch=amd64&platform=nocloud
#   with `qemu-guest-agent`
variable "talos_version" { type = string }
variable "talos_image_factory_id" { type = string }

variable "talos_cluster_name" { type = string }
variable "talos_cluster_endpoint" { type = string }
variable "talos_cluster_vip" { type = string }

variable "talos_kubernetes_version" { type = string }

variable "talos_node_ips_control_plane" { type = list(string) }
variable "talos_node_ips_workers" { type = list(string) }

# ---------------------------------------------------------------------------
# VM Creation.
# ---------------------------------------------------------------------------

variable "nodes" {
  description = "List of nodes and their configurations."
  type = list(object({
    vm_vm_name                   = string
    vm_image_target_datastore_id = string
    vm_node_name                 = string
    vm_vm_id                     = number
    vm_tags                      = list(string)

    vm_on_boot         = bool
    vm_stop_on_destroy = bool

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
  }))
}

# variable "initialization_user_account_username" { type = string }
# variable "initialization_user_account_keys" { type = list(string) }

