terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.111"
    }
  }

  # This block is weird, you can't use variables, see doc:
  # https://docs.gitea.com/usage/packages/terraform/
  # opentofu.org/docs/language/state/encryption/
  backend "http" {
    address        = "https://gitea.server.local.c4pt41nr3x.xyz/api/packages/opentofu/terraform/state/proxmox"
    lock_address   = "https://gitea.server.local.c4pt41nr3x.xyz/api/packages/opentofu/terraform/state/proxmox/lock"
    unlock_address = "https://gitea.server.local.c4pt41nr3x.xyz/api/packages/opentofu/terraform/state/proxmox/lock"
    lock_method    = "POST"
    unlock_method  = "DELETE"

    # username       = "opentofu" # The user on gitea.
    # password       = "" # token with "package" permission.
  }

  encryption {
    key_provider "pbkdf2" "my_key_provider_name" {
      passphrase = var.backend_state_encryption_passphrase
    }

    method "aes_gcm" "my_method_name" {
      keys = key_provider.pbkdf2.my_key_provider_name
    }

    state {
      method   = method.aes_gcm.my_method_name
      enforced = true
    }
  }
}
