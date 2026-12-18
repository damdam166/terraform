# =============================================================================
# Zone: local.c4pt41nr3x.xyz (Tailscale view)
# =============================================================================

resource "bind9_zone" "local_c4pt41nr3x_xyz_tailscale" {
  name        = "local.c4pt41nr3x.xyz"
  type        = "master"
  comment     = "Tailscale zone - served to Tailscale clients only"

  # SOA record configuration from zone file
  soa_mname   = "local.c4pt41nr3x.xyz"
  soa_rname   = "hostmaster.local.c4pt41nr3x.xyz"
  soa_refresh = 86400
  soa_retry   = 7200
  soa_expire  = 3600000
  soa_minimum = 3600
  default_ttl = 3600

  # Nameservers
  nameservers = [
    "ns1.local.c4pt41nr3x.xyz",
  ]

  ns_addresses = {
    "ns1.local.c4pt41nr3x.xyz" = "100.76.148.115"
  }

  allow_query    = ["tailscale", "lan"]
  allow_transfer = []
  allow_update   = []
  notify         = false

  depends_on = [
    bind9_acl.lan,
    bind9_acl.tailscale,
  ]
}

# -----------------------------------------------------------------------------
# A Records
# -----------------------------------------------------------------------------

resource "bind9_record" "ns1_tailscale" {
  for_each = local.tailscale_a_records

  zone    = bind9_zone.local_c4pt41nr3x_xyz_tailscale.name
  name    = "ns1"
  type    = "A"
  ttl     = 3600
  records = ["100.76.148.115"]
}

resource "bind9_record" "tailscale_a_records" {
  for_each = var.tailscale_a_records

  zone    = bind9_zone.local_c4pt41nr3x_xyz_tailscale.name
  name    = each.key
  type    = "A"
  ttl     = 300
  records = [each.value]
}
