# modules/dns/outputs.tf
# Outputs for the actual bind9 resources created in this module

# -----------------------------------------------------------------------------
# Zone outputs
# -----------------------------------------------------------------------------

output "lan_zone_name" {
  description = "LAN zone name"
  value       = bind9_zone.local_c4pt41nr3x_xyz_lan.name
}

output "mgmt_zone_name" {
  description = "MGMT zone name"
  value       = bind9_zone.mgmt_c4pt41nr3x_xyz_lan.name
}

# -----------------------------------------------------------------------------
# CNAME Record outputs
# -----------------------------------------------------------------------------

output "service_cnames" {
  description = "Service CNAME records"
  value       = var.bind9_zone_lan_cname_records
}
