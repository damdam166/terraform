# outputs.tf
# output "ssh_key_file" {
#   value = {
#     ssh_key        = file(var.proxmox_ssh_private_key_file)
#   }
# }

# ------------------------------------------------------------
# Talos module.
# ------------------------------------------------------------

output "talosconfig" {
  value     = module.talos.talosconfig
  sensitive = true
}

output "kubeconfig" {
  value     = module.talos.kubeconfig
  sensitive = true
}

