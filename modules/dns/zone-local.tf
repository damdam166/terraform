# =============================================================================
# Zone: local.c4pt41nr3x.xyz (LAN view)
# =============================================================================

resource "bind9_zone" "local_c4pt41nr3x_xyz_lan" {
  name = "local.c4pt41nr3x.xyz"
  type = "master"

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
    "ns1.local.c4pt41nr3x.xyz" = "10.10.0.4"
  }

  allow_query            = ["lan", "mgmt", "tailscale"]
  allow_transfer         = []
  allow_update           = ["ddns"]
  delete_file_on_destroy = true
  notify                 = true

  depends_on = [
    bind9_acl.lan,
    bind9_acl.mgmt,
    bind9_acl.tailscale,
    bind9_acl.ddns,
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
  records = ["10.10.0.4"]
}

resource "bind9_record" "server_lan" {
  zone    = bind9_zone.local_c4pt41nr3x_xyz_lan.name
  name    = "server"
  type    = "A"
  ttl     = 3600
  records = ["10.10.0.100"]
}

resource "bind9_record" "lan_a_records" {
  for_each = var.bind9_zone_lan_a_records

  zone    = bind9_zone.local_c4pt41nr3x_xyz_lan.name
  name    = each.key
  type    = "A"
  ttl     = 3600
  records = [each.value]
}

# -----------------------------------------------------------------------------
# CNAME Records
# -----------------------------------------------------------------------------

resource "bind9_record" "service_cnames_lan" {
  for_each = toset(var.bind9_zone_lan_cname_records)

  zone    = bind9_zone.local_c4pt41nr3x_xyz_lan.name
  name    = each.key
  type    = "CNAME"
  ttl     = 300
  records = ["server.local.c4pt41nr3x.xyz."]
}

# -----------------------------------------------------------------------------
# Zone: Reverse DNS for 10.10.0.0/24 (0.10.10.in-addr.arpa)
# -----------------------------------------------------------------------------

resource "bind9_zone" "reverse_10_10_0" {
  name = "0.10.10.in-addr.arpa"
  type = "master"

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
    "ns1.local.c4pt41nr3x.xyz" = "10.10.0.4"
  }

  allow_query    = ["lan", "tailscale"]
  allow_transfer = []
  allow_update   = ["ddns"]
  notify         = false

  depends_on = [
    bind9_acl.lan,
    bind9_acl.tailscale,
    bind9_acl.ddns,
  ]
}

# -----------------------------------------------------------------------------
# PTR Records - Reverse zone
# -----------------------------------------------------------------------------

resource "bind9_record" "ptr_ns1_reverse_lan" {
  zone    = bind9_zone.reverse_10_10_0.name
  name    = "100"
  type    = "PTR"
  ttl     = 300
  records = ["ns1.local.c4pt41nr3x.xyz."]
}

# -----------------------------------------------------------------------------
# DNSSEC
# -----------------------------------------------------------------------------

# resource "bind9_dnssec_key" "ksk" {
#   zone      = bind9_zone.local_c4pt41nr3x_xyz_lan.name
#   key_type  = "KSK"
#   algorithm = 13 # ECDSAP256SHA256
#   ttl       = 3600
# }

# # Generate ZSK (Zone Signing Key)
# resource "bind9_dnssec_key" "zsk" {
#   zone      = bind9_zone.local_c4pt41nr3x_xyz_lan.name
#   key_type  = "ZSK"
#   algorithm = 13 # ECDSAP256SHA256
#   ttl       = 300
#   sign_zone = true

#   depends_on = [bind9_dnssec_key.ksk]
# }
