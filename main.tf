# main.tf
# ------------------------------------------------------------
# Misc module.
# ------------------------------------------------------------

module "sandbox-1" {
  source = "./modules/misc"

  proxmox_api_endpoint = var.proxmox_api_endpoint
  proxmox_api_token = var.proxmox_api_token

  vm_name              = "sandbox-1"
  node_name            = "pve-01"
  vm_id                = 411
  template_vm_id       = 410
  clone_full           = true
  cpu_cores            = 2
  cpu_type             = "x86-64-v2-AES"
  memory_dedicated     = 4096
  disk_datastore_id    = "pve-01-main-zfs"
  disk_interface       = "virtio0"
  disk_size            = 10
  network_bridge       = "vmbr0"
  network_vlan_tag     = 10
  agent_enabled        = true
  agent_timeout        = "10m"
  ipv4_address         = "10.10.0.11/24"
  ip_gateway           = "10.10.0.1"
  # user_account_username = "admin"
  # user_account_keys     = []
}

module "agent-1" {
  source = "./modules/misc"

  proxmox_api_endpoint = var.proxmox_api_endpoint
  proxmox_api_token = var.proxmox_api_token

  vm_name              = "agent-1"
  node_name            = "pve-03"
  vm_id                = 491
  template_vm_id       = 490
  clone_full           = true
  cpu_cores            = 2
  cpu_type             = "x86-64-v2-AES"
  memory_dedicated     = 4096
  disk_datastore_id    = "pve-03-main-zfs"
  disk_interface       = "virtio0"
  disk_size            = 20
  network_bridge       = "vmbr0"
  network_vlan_tag     = 10
  agent_enabled        = true
  agent_timeout        = "10m"
  ipv4_address         = "10.10.0.91/24"
  ip_gateway           = "10.10.0.1"
  # user_account_username = "admin"
  # user_account_keys     = []
}

module "gitea-runner-1" {
  source = "./modules/misc"

  proxmox_api_endpoint = var.proxmox_api_endpoint
  proxmox_api_token = var.proxmox_api_token

  vm_name              = "gitea-runner-1"
  node_name            = "pve-04"
  vm_id                = 481
  template_vm_id       = 480
  clone_full           = true
  cpu_cores            = 4
  cpu_type             = "x86-64-v2-AES"
  memory_dedicated     = 8096
  disk_datastore_id    = "pve-04-main-zfs"
  disk_interface       = "virtio0"
  disk_size            = 60
  network_bridge       = "vmbr0"
  network_vlan_tag     = 10
  agent_enabled        = true
  agent_timeout        = "10m"
  ipv4_address         = "10.10.0.81/24"
  ip_gateway           = "10.10.0.1"
  # user_account_username = "admin"
  # user_account_keys     = []
}

module "gitea-runner-2" {
  source = "./modules/misc"

  proxmox_api_endpoint = var.proxmox_api_endpoint
  proxmox_api_token = var.proxmox_api_token

  vm_name              = "gitea-runner-2"
  node_name            = "pve-04"
  vm_id                = 482
  template_vm_id       = 480
  clone_full           = true
  cpu_cores            = 4
  cpu_type             = "x86-64-v2-AES"
  memory_dedicated     = 8096
  disk_datastore_id    = "pve-04-main-zfs"
  disk_interface       = "virtio0"
  disk_size            = 60
  network_bridge       = "vmbr0"
  network_vlan_tag     = 10
  agent_enabled        = true
  agent_timeout        = "10m"
  ipv4_address         = "10.10.0.82/24"
  ip_gateway           = "10.10.0.1"
  # user_account_username = "admin"
  # user_account_keys     = []
}

# ------------------------------------------------------------
# DNS module.
# ------------------------------------------------------------



# ------------------------------------------------------------
# Talos module.
# ------------------------------------------------------------



