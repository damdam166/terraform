# modules/misc/outputs.tf

output "vm_summary" {
  description = "id, name, node_name, vm_id"
  value = {
    id        = proxmox_virtual_environment_vm.generic.id
    name      = proxmox_virtual_environment_vm.generic.name
    node_name = proxmox_virtual_environment_vm.generic.node_name
    vm_id     = proxmox_virtual_environment_vm.generic.vm_id
  }
}
