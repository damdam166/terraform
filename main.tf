# main.tf
# ------------------------------------------------------------
# Misc module.
# ------------------------------------------------------------

module "misc" {
  source = "./modules/misc"

  proxmox_api_endpoint = var.proxmox_api_endpoint
  proxmox_api_token    = var.proxmox_api_token
  proxmox_ssh_username = var.proxmox_ssh_username

  nodes = [
    {
      vm_vm_name           = "sandbox-1"
      vm_node_name         = "pve-01"
      vm_vm_id             = 411
      vm_template_vm_id    = 410
      vm_clone_full        = true
      vm_cpu_cores         = 2
      vm_cpu_type          = "x86-64-v2-AES"
      vm_memory_dedicated  = 8096
      vm_disk_datastore_id = "pve-01-main-zfs"
      vm_disk_interface    = "virtio0"
      vm_disk_size         = 10
      vm_network_bridge    = "vmbr0"
      vm_network_vlan_tag  = 10
      vm_agent_enabled     = true
      vm_agent_timeout     = "10m"
      vm_ipv4_address      = "10.10.0.11/16"
      vm_ip_gateway        = "10.10.0.1"
      vm_dns_servers       = ["10.10.0.1", "1.1.1.1"]
      # vm_user_account_username = "admin"
      # vm_user_account_keys     = []
    },

    {
      vm_vm_name           = "agent-1"
      vm_node_name         = "pve-03"
      vm_vm_id             = 491
      vm_template_vm_id    = 490
      vm_clone_full        = true
      vm_cpu_cores         = 2
      vm_cpu_type          = "x86-64-v2-AES"
      vm_memory_dedicated  = 4096
      vm_disk_datastore_id = "pve-03-main-zfs"
      vm_disk_interface    = "virtio0"
      vm_disk_size         = 20
      vm_network_bridge    = "vmbr0"
      vm_network_vlan_tag  = 10
      vm_agent_enabled     = true
      vm_agent_timeout     = "10m"
      vm_ipv4_address      = "10.10.0.91/16"
      vm_ip_gateway        = "10.10.0.1"
      vm_dns_servers       = ["10.10.0.1", "1.1.1.1"]
      # vm_user_account_username = "admin"
      # vm_user_account_keys     = []
    },

    # {
    #   vm_vm_name           = "minecraft"
    #   vm_node_name         = "pve-03"
    #   vm_vm_id             = 502
    #   vm_template_vm_id    = 501
    #   vm_clone_full        = true
    #   vm_cpu_cores         = 6
    #   vm_cpu_type          = "x86-64-v2-AES"
    #   vm_memory_dedicated  = 14000
    #   vm_disk_datastore_id = "pve-03-main-zfs"
    #   vm_disk_interface    = "virtio0"
    #   vm_disk_size         = 20
    #   vm_network_bridge    = "vmbr0"
    #   vm_network_vlan_tag  = 10
    #   vm_agent_enabled     = true
    #   vm_agent_timeout     = "10m"
    #   vm_ipv4_address      = "10.10.0.42/16"
    #   vm_ip_gateway        = "10.10.0.1"
    #   vm_dns_servers       = ["10.50.0.1", "1.1.1.1"]
    #   # vm_user_account_username = "admin"
    #   # vm_user_account_keys     = []
    # },


    {
      vm_vm_name           = "gitea-runner-1"
      vm_node_name         = "pve-04"
      vm_vm_id             = 481
      vm_template_vm_id    = 480
      vm_clone_full        = true
      vm_cpu_cores         = 4
      vm_cpu_type          = "x86-64-v2-AES"
      vm_memory_dedicated  = 8096
      vm_disk_datastore_id = "pve-04-main-zfs"
      vm_disk_interface    = "virtio0"
      vm_disk_size         = 60
      vm_network_bridge    = "vmbr0"
      vm_network_vlan_tag  = 10
      vm_agent_enabled     = true
      vm_agent_timeout     = "10m"
      vm_ipv4_address      = "10.10.0.81/16"
      vm_ip_gateway        = "10.10.0.1"
      vm_dns_servers       = ["10.10.0.1", "1.1.1.1"]
      # vm_user_account_username = "admin"
      # vm_user_account_keys     = []
    },

    {
      vm_vm_name           = "gitea-runner-2"
      vm_node_name         = "pve-04"
      vm_vm_id             = 482
      vm_template_vm_id    = 480
      vm_clone_full        = true
      vm_cpu_cores         = 4
      vm_cpu_type          = "x86-64-v2-AES"
      vm_memory_dedicated  = 8096
      vm_disk_datastore_id = "pve-04-main-zfs"
      vm_disk_interface    = "virtio0"
      vm_disk_size         = 60
      vm_network_bridge    = "vmbr0"
      vm_network_vlan_tag  = 10
      vm_agent_enabled     = true
      vm_agent_timeout     = "10m"
      vm_ipv4_address      = "10.10.0.82/16"
      vm_ip_gateway        = "10.10.0.1"
      vm_dns_servers       = ["10.10.0.1", "1.1.1.1"]
      # vm_user_account_username = "admin"
      # vm_user_account_keys     = []
    },
  ]
}

# ------------------------------------------------------------
# DNS module.
# ------------------------------------------------------------

module "dns-app01" {
  source = "./modules/dns"

  proxmox_api_endpoint = var.proxmox_api_endpoint
  proxmox_api_token    = var.proxmox_api_token

  bind9_endpoint = var.bind9_endpoint
  bind9_api_key  = var.bind9_api_key

  lxc_node_name              = "pve-01"
  lxc_vm_id                  = 8101
  lxc_template_file_id       = "data2:vztmpl/ubuntu-24.04-standard_24.04-2_amd64.tar.zst"
  lxc_os_type                = "ubuntu"
  lxc_cpu_cores              = 2
  lxc_memory_dedicated       = 1024
  lxc_disk_datastore_id      = "pve-01-main-zfs"
  lxc_disk_size              = 6
  lxc_network_interface_name = "net0"
  lxc_network_bridge         = "vmbr0"
  lxc_network_vlan_tag       = 10
  lxc_hostname               = "dns-01"
  lxc_ipv4_address           = "10.10.0.4/16"
  lxc_ip_gateway             = "10.10.0.1"
  lxc_user_account_keys      = var.initialization_user_account_keys
  lxc_unprivileged           = true
  lxc_features_nesting       = true

  # mgmt.c4pt41nr3x.xyz.
  bind9_zone_mgmt_a_records = {
    "firewall" = "10.50.0.1"
    "server"   = "10.50.0.100"
    "pve-01"   = "10.50.0.101"
    "pve-02"   = "10.50.0.102"
    "pve-03"   = "10.50.0.103"
    "pve-04"   = "10.50.0.104"
  }

  # mgmt.c4pt41nr3x.xyz.
  bind9_zone_mgmt_cname_records = {}

  # local.c4pt41nr3x.xyz.
  bind9_zone_lan_a_records = {
    "dns-01"         = "10.10.0.4"
    "server"         = "10.10.0.100"
    "sandbox-1"      = "10.10.0.11"
    "gitea-runner-1" = "10.10.0.81"
    "gitea-runner-2" = "10.10.0.82"
    "agent-1"        = "10.10.0.91"
    "minecraft"      = "10.10.0.42"
  }

  # local.c4pt41nr3x.xyz.
  bind9_zone_lan_cname_records = {
    "frontpage.server" = "server.local.c4pt41nr3x.xyz."
    "music.server" = "server.local.c4pt41nr3x.xyz."
    "movies.server" = "server.local.c4pt41nr3x.xyz."
    "stats.server" = "server.local.c4pt41nr3x.xyz."
    "vaultwarden.server" = "server.local.c4pt41nr3x.xyz."
    "qbittorrent.server" = "server.local.c4pt41nr3x.xyz."
    "kanboard.server" = "server.local.c4pt41nr3x.xyz."
    "overleaf.server" = "server.local.c4pt41nr3x.xyz."
    "libreoffice.server" = "server.local.c4pt41nr3x.xyz."
    "yopass.server" = "server.local.c4pt41nr3x.xyz."
    "plex.server" = "server.local.c4pt41nr3x.xyz."
    "homeassistant.server" = "server.local.c4pt41nr3x.xyz."
    "pingvin.server" = "server.local.c4pt41nr3x.xyz."
    "microbin.server" = "server.local.c4pt41nr3x.xyz."
    "heimdall.server" = "server.local.c4pt41nr3x.xyz."
    "homepage.server" = "server.local.c4pt41nr3x.xyz."
    "wireguard.server" = "server.local.c4pt41nr3x.xyz."
    "flaresolverr.server" = "server.local.c4pt41nr3x.xyz."
    "jackett.server" = "server.local.c4pt41nr3x.xyz."
    "image.server" = "server.local.c4pt41nr3x.xyz."
    "traefik.server" = "server.local.c4pt41nr3x.xyz."
    "navidrome.server" = "server.local.c4pt41nr3x.xyz."
    "blog.server" = "server.local.c4pt41nr3x.xyz."
    "umami.server" = "server.local.c4pt41nr3x.xyz."
    "miniflux.server" = "server.local.c4pt41nr3x.xyz."
    "gitea.server" = "server.local.c4pt41nr3x.xyz."
    "registry.server" = "server.local.c4pt41nr3x.xyz."
    "infisical.server" = "server.local.c4pt41nr3x.xyz."
    "openbao.server" = "server.local.c4pt41nr3x.xyz."
    "keycloak.server" = "server.local.c4pt41nr3x.xyz."
    "auth.server" = "server.local.c4pt41nr3x.xyz."
  }

  # prod.c4pt41nr3x.xyz.
  bind9_zone_prod_a_records = {
    "cluster-vip" = "10.20.0.10"
    "talos-cp1"   = "10.20.0.11"
    "talos-cp2"   = "10.20.0.12"
    "talos-cp3"   = "10.20.0.13"
    "talos-cp4"   = "10.20.0.14"
    "talos-cp5"   = "10.20.0.15"
    "talos-cp6"   = "10.20.0.16"
    "talos-cp7"   = "10.20.0.17"
    # "talos-cp8"   = "10.20.0.18"
    "k8s-traefik-ingress" = "10.20.1.20"
  }

  # prod.c4pt41nr3x.xyz.
  bind9_zone_prod_cname_records = {
    "traefik" = "k8s-traefik-ingress.prod.c4pt41nr3x.xyz."
    "demo-nginx" = "k8s-traefik-ingress.prod.c4pt41nr3x.xyz."
  }
}

# ------------------------------------------------------------
# Talos module.
# ------------------------------------------------------------

module "talos" {
  source = "./modules/talos"

  proxmox_api_endpoint         = var.proxmox_api_endpoint
  proxmox_api_token            = var.proxmox_api_token
  proxmox_ssh_username         = var.proxmox_ssh_username
  proxmox_ssh_private_key_file = var.proxmox_ssh_private_key_file

  talos_version          = "1.14.8"
  talos_image_factory_id = "ce4c980550dd2ab1b17bbf2b08801c7eb59418eafe8f279833297925d67c7515"

  # initialization_user_account_username = var.initialization_user_account_username
  # initialization_user_account_keys = var.initialization_user_account_keys

  talos_cluster_name       = "MyCoolCluster"
  talos_kubernetes_version = "1.35.2"
  talos_cluster_endpoint   = "https://10.20.0.11:6443"
  talos_cluster_vip        = "10.20.0.10"

  talos_node_ips_control_plane = [
    "10.20.0.11",
    "10.20.0.12",
    "10.20.0.13",
  ]

  talos_node_ips_workers = [
    "10.20.0.14",
    "10.20.0.15",
    "10.20.0.16",
    "10.20.0.17",
  ]

  nodes = [
    {
      vm_vm_name                   = "talos-cp1"
      vm_image_target_datastore_id = "local"
      vm_node_name                 = "pve-01"
      vm_vm_id                     = 1111
      vm_tags                      = ["talos", "cloud", "amd64", "1.14.18"]
      vm_on_boot                   = true
      vm_stop_on_destroy           = true
      vm_cpu_cores                 = 2
      vm_cpu_type                  = "x86-64-v2-AES"
      vm_memory_dedicated          = 4096
      vm_disk_datastore_id         = "pve-01-main-zfs"
      vm_disk_interface            = "virtio0"
      vm_disk_size                 = 10
      vm_network_bridge            = "vmbr0"
      vm_network_vlan_tag          = 20
      vm_agent_enabled             = true
      vm_agent_timeout             = "10m"
      vm_ipv4_address              = "10.20.0.11/16"
      vm_ip_gateway                = "10.20.0.1"
      vm_dns_servers               = ["10.20.0.1", "1.1.1.1"]
    },

    {
      vm_vm_name                   = "talos-cp2"
      vm_image_target_datastore_id = "local"
      vm_node_name                 = "pve-01"
      vm_vm_id                     = 1112
      vm_tags                      = ["talos", "cloud", "amd64", "1.14.18"]
      vm_on_boot                   = true
      vm_stop_on_destroy           = true
      vm_cpu_cores                 = 2
      vm_cpu_type                  = "x86-64-v2-AES"
      vm_memory_dedicated          = 4096
      vm_disk_datastore_id         = "pve-01-main-zfs"
      vm_disk_interface            = "virtio0"
      vm_disk_size                 = 10
      vm_network_bridge            = "vmbr0"
      vm_network_vlan_tag          = 20
      vm_agent_enabled             = true
      vm_agent_timeout             = "10m"
      vm_ipv4_address              = "10.20.0.12/16"
      vm_ip_gateway                = "10.20.0.1"
      vm_dns_servers               = ["10.20.0.1", "1.1.1.1"]
    },

    {
      vm_vm_name                   = "talos-cp3"
      vm_image_target_datastore_id = "local"
      vm_node_name                 = "pve-01"
      vm_vm_id                     = 1113
      vm_tags                      = ["talos", "cloud", "amd64", "1.14.18"]
      vm_on_boot                   = true
      vm_stop_on_destroy           = true
      vm_cpu_cores                 = 2
      vm_cpu_type                  = "x86-64-v2-AES"
      vm_memory_dedicated          = 4096
      vm_disk_datastore_id         = "pve-01-main-zfs"
      vm_disk_interface            = "virtio0"
      vm_disk_size                 = 10
      vm_network_bridge            = "vmbr0"
      vm_network_vlan_tag          = 20
      vm_agent_enabled             = true
      vm_agent_timeout             = "10m"
      vm_ipv4_address              = "10.20.0.13/16"
      vm_ip_gateway                = "10.20.0.1"
      vm_dns_servers               = ["10.20.0.1", "1.1.1.1"]
    },

    {
      vm_vm_name                   = "talos-cp4"
      vm_image_target_datastore_id = "local"
      vm_node_name                 = "pve-02"
      vm_vm_id                     = 1114
      vm_tags                      = ["talos", "cloud", "amd64", "1.14.18"]
      vm_on_boot                   = true
      vm_stop_on_destroy           = true
      vm_cpu_cores                 = 2
      vm_cpu_type                  = "x86-64-v2-AES"
      vm_memory_dedicated          = 4096
      vm_disk_datastore_id         = "pve-02-main-zfs"
      vm_disk_interface            = "virtio0"
      vm_disk_size                 = 10
      vm_network_bridge            = "vmbr0"
      vm_network_vlan_tag          = 20
      vm_agent_enabled             = true
      vm_agent_timeout             = "10m"
      vm_ipv4_address              = "10.20.0.14/16"
      vm_ip_gateway                = "10.20.0.1"
      vm_dns_servers               = ["10.20.0.1", "1.1.1.1"]
    },

    {
      vm_vm_name                   = "talos-cp5"
      vm_image_target_datastore_id = "local"
      vm_node_name                 = "pve-02"
      vm_vm_id                     = 1115
      vm_tags                      = ["talos", "cloud", "amd64", "1.14.18"]
      vm_on_boot                   = true
      vm_stop_on_destroy           = true
      vm_cpu_cores                 = 2
      vm_cpu_type                  = "x86-64-v2-AES"
      vm_memory_dedicated          = 4096
      vm_disk_datastore_id         = "pve-02-main-zfs"
      vm_disk_interface            = "virtio0"
      vm_disk_size                 = 10
      vm_network_bridge            = "vmbr0"
      vm_network_vlan_tag          = 20
      vm_agent_enabled             = true
      vm_agent_timeout             = "10m"
      vm_ipv4_address              = "10.20.0.15/16"
      vm_ip_gateway                = "10.20.0.1"
      vm_dns_servers               = ["10.20.0.1", "1.1.1.1"]
    },

    {
      vm_vm_name                   = "talos-cp6"
      vm_image_target_datastore_id = "local"
      vm_node_name                 = "pve-02"
      vm_vm_id                     = 1116
      vm_tags                      = ["talos", "cloud", "amd64", "1.14.18"]
      vm_on_boot                   = true
      vm_stop_on_destroy           = true
      vm_cpu_cores                 = 2
      vm_cpu_type                  = "x86-64-v2-AES"
      vm_memory_dedicated          = 4096
      vm_disk_datastore_id         = "pve-02-main-zfs"
      vm_disk_interface            = "virtio0"
      vm_disk_size                 = 10
      vm_network_bridge            = "vmbr0"
      vm_network_vlan_tag          = 20
      vm_agent_enabled             = true
      vm_agent_timeout             = "10m"
      vm_ipv4_address              = "10.20.0.16/16"
      vm_ip_gateway                = "10.20.0.1"
      vm_dns_servers               = ["10.20.0.1", "1.1.1.1"]
    },

    {
      vm_vm_name                   = "talos-cp7"
      vm_image_target_datastore_id = "local"
      vm_node_name                 = "pve-02"
      vm_vm_id                     = 1117
      vm_tags                      = ["talos", "cloud", "amd64", "1.14.18"]
      vm_on_boot                   = true
      vm_stop_on_destroy           = true
      vm_cpu_cores                 = 2
      vm_cpu_type                  = "x86-64-v2-AES"
      vm_memory_dedicated          = 4096
      vm_disk_datastore_id         = "pve-02-main-zfs"
      vm_disk_interface            = "virtio0"
      vm_disk_size                 = 10
      vm_network_bridge            = "vmbr0"
      vm_network_vlan_tag          = 20
      vm_agent_enabled             = true
      vm_agent_timeout             = "10m"
      vm_ipv4_address              = "10.20.0.17/16"
      vm_ip_gateway                = "10.20.0.1"
      vm_dns_servers               = ["10.20.0.1", "1.1.1.1"]
    },
  ]
}

