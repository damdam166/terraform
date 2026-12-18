# =============================================================================
# Zone: local.c4pt41nr3x.xyz (LAN view)
# =============================================================================

resource "bind9_zone" "local_c4pt41nr3x_xyz_lan" {
  name        = "local.c4pt41nr3x.xyz"
  type        = "master"
  comment     = "LAN zone"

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
    "ns1.local.c4pt41nr3x.xyz" = "10.10.0.100"
  }

  allow_query    = ["lan", "tailscale"]
  allow_transfer = []
  allow_update   = []
  notify         = true

  depends_on = [
    bind9_acl.lan,
    bind9_acl.tailscale,
  ]
}

# -----------------------------------------------------------------------------
# A Records
# -----------------------------------------------------------------------------

resource "bind9_record" "ns1_lan" {
  zone    = bind9_zone.local_c4pt41nr3x_xyz_lan.name
  name    = "ns1"
  type    = "A"
  ttl     = 3600
  records = ["10.10.0.100"]
}

resource "bind9_record" "server_lan" {
  zone    = bind9_zone.local_c4pt41nr3x_xyz_lan.name
  name    = "server"
  type    = "A"
  ttl     = 300
  records = ["10.10.0.100"]
}

resource "bind9_record" "lan_a_records" {
  for_each = var.lan_a_records

  zone    = bind9_zone.local_c4pt41nr3x_xyz_lan.name
  name    = each.key
  type    = "A"
  ttl     = 300
  records = [each.value]
}

# -----------------------------------------------------------------------------
# CNAME Records
# -----------------------------------------------------------------------------

resource "bind9_record" "service_cnames_lan" {
  for_each = toset(var.lan_cnames)

  zone    = bind9_zone.local_c4pt41nr3x_xyz_lan.name
  name    = each.key
  type    = "CNAME"
  ttl     = 3600
  records = ["server.local.c4pt41nr3x.xyz."]
}

# -----------------------------------------------------------------------------
# Zone: Reverse DNS for 10.10.0.0/24 (0.10.10.in-addr.arpa)
# -----------------------------------------------------------------------------

resource "bind9_zone" "reverse_10_10_0" {
  name        = "0.10.10.in-addr.arpa"
  type        = "master"
  comment     = "Reverse zone for 10.10.0.0/24"

  # SOA record configuration
  soa_mname   = "ns1.local.c4pt41nr3x.xyz"
  soa_rname   = "hostmaster.local.c4pt41nr3x.xyz"
  soa_refresh = 86400
  soa_retry   = 7200
  soa_expire  = 3600000
  soa_minimum = 3600
  default_ttl = 3600

  nameservers = [
    "ns1.local.c4pt41nr3x.xyz",
  ]

  ns_addresses = {
    "ns1.local.c4pt41nr3x.xyz" = "10.10.0.100"
  }

  allow_query    = ["lan", "tailscale"]
  allow_transfer = []
  allow_update   = []
  notify         = false

  depends_on = [
    bind9_acl.lan,
    bind9_acl.tailscale,
  ]
}

# -----------------------------------------------------------------------------
# PTR Records - Reverse zone
# -----------------------------------------------------------------------------

resource "bind9_record" "ptr_ns1_reverse" {
  zone    = bind9_zone.reverse_10_10_0.name
  name    = "100"
  type    = "PTR"
  ttl     = 300
  records = ["ns1.local.c4pt41nr3x.xyz."]
}

resource "bind9_record" "ptr_server_reverse" {
  zone    = bind9_zone.reverse_10_10_0.name
  name    = "100"
  type    = "PTR"
  ttl     = 300
  records = ["server.local.c4pt41nr3x.xyz."]
}
