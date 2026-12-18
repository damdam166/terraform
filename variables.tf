# ---------------------------------------------------------------------------
# Backend state registry (keeps the terraform.tf file remotely).
# ---------------------------------------------------------------------------

variable "backend_state_encryption_passphrase" {
  description = "Encryption is not available in Terraform, only Opentofu."
  default     = "changeme!"
  sensitive   = true
}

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

# ------------------------------------------------------------
# Bind9.
# ------------------------------------------------------------

variable "bind9_endpoint" { type = string }

variable "bind9_api_key" {
  type        = string
  sensitive   = true
}

