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

variable "proxmox_ssh_username" { type = string }
variable "proxmox_ssh_private_key_file" { type = string }
variable "initialization_user_account_username" { type = string }
variable "initialization_user_account_keys" { type = list(string) }

# ------------------------------------------------------------
# Bind9.
# ------------------------------------------------------------

variable "bind9_endpoint" { type = string }

variable "bind9_api_key" {
  type      = string
  sensitive = true
}

