# modules/dns/outputs.tf
# Outputs for the actual bind9 resources created in this module

# -----------------------------------------------------------------------------
# Zone outputs
# -----------------------------------------------------------------------------

output "lan_zone_name" {
  description = "LAN zone name"
  value       = bind9_zone.local_c4pt41nr3x_xyz_lan.name
}

output "tailscale_zone_name" {
  description = "Tailscale zone name"
  value       = bind9_zone.local_c4pt41nr3x_xyz_tailscale.name
}

output "reverse_zone_name" {
  description = "Reverse DNS zone name (10.10.0.0/24)"
  value       = bind9_zone.reverse_10_10_0.name
}

# -----------------------------------------------------------------------------
# A Record outputs
# -----------------------------------------------------------------------------

output "lan_a_records" {
  description = "A records in LAN zone"
  value = {
    ns1    = bind9_record.ns1_lan.records
    server = bind9_record.server_lan.records
  }
}

output "tailscale_a_records" {
  description = "A records in Tailscale zone"
  value = {
    ns1      = bind9_record.ns1_tailscale.records
    firewall = bind9_record.firewall_tailscale.records
    t480     = bind9_record.t480_tailscale.records
    pixel_4a = bind9_record.pixel_4a_tailscale.records
  }
}

# -----------------------------------------------------------------------------
# CNAME Record outputs
# -----------------------------------------------------------------------------

output "service_cnames" {
  description = "Service CNAME records"
  value       = local.service_cnames
}
