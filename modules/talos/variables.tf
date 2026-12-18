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

# ---------------------------------------------------------------------------
# Talos.
# ---------------------------------------------------------------------------

# https://factory.talos.dev/?target=cloud&version=1.14.8&arch=amd64&platform=nocloud
#   with `qemu-guest-agent`
variable "talos_image_factory_id" { type = string }

