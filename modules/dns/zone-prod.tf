# =============================================================================
# Zone: prod.c4pt41nr3x.xyz (LAN view)
# =============================================================================

resource "bind9_zone" "prod_c4pt41nr3x_xyz_lan" {
  name = "prod.c4pt41nr3x.xyz"
  type = "master"

  # SOA record configuration from zone file
  soa_mname   = "prod.c4pt41nr3x.xyz"
  soa_rname   = "hostmaster.prod.c4pt41nr3x.xyz"
  soa_refresh = 86400
  soa_retry   = 7200
  soa_expire  = 3600000
  soa_minimum = 3600
  default_ttl = 3600

  # Nameservers
  nameservers = [
    "ns1.prod.c4pt41nr3x.xyz",
  ]

  ns_addresses = {
    "ns1.prod.c4pt41nr3x.xyz" = "10.10.0.4"
  }

  allow_query            = ["mgmt", "prod", "tailscale"]
  allow_transfer         = []
  allow_update           = ["ddns"]
  delete_file_on_destroy = true
  notify                 = true

  depends_on = [
    bind9_acl.mgmt,
    bind9_acl.prod,
    bind9_acl.tailscale,
    bind9_acl.ddns,
  ]
}

# -----------------------------------------------------------------------------
# A Records
# -----------------------------------------------------------------------------

resource "bind9_record" "prod_a_records" {
  for_each = var.bind9_zone_prod_a_records

  zone    = bind9_zone.prod_c4pt41nr3x_xyz_lan.name
  name    = each.key
  type    = "A"
  ttl     = 300
  records = [each.value]
}

# -----------------------------------------------------------------------------
# CNAME Records
# -----------------------------------------------------------------------------

resource "bind9_record" "service_cnames_prod" {
  for_each = toset(var.bind9_zone_prod_cname_records)

  zone    = bind9_zone.prod_c4pt41nr3x_xyz_lan.name
  name    = each.key
  type    = "CNAME"
  ttl     = 300
  records = ["prod.c4pt41nr3x.xyz."]
}

# -----------------------------------------------------------------------------
# Zone: Reverse DNS for 10.20.0.0/24 (0.20.10.in-addr.arpa)
# -----------------------------------------------------------------------------

resource "bind9_zone" "reverse_10_20_0" {
  name = "0.20.10.in-addr.arpa"
  type = "master"

  # SOA record configuration
  soa_mname   = "ns1.prod.c4pt41nr3x.xyz"
  soa_rname   = "hostmaster.prod.c4pt41nr3x.xyz"
  soa_refresh = 86400
  soa_retry   = 7200
  soa_expire  = 3600000
  soa_minimum = 3600
  default_ttl = 3600

  nameservers = [
    "ns1.prod.c4pt41nr3x.xyz",
  ]

  ns_addresses = {
    "ns1.prod.c4pt41nr3x.xyz" = "10.10.0.4"
  }

  allow_query    = ["prod", "mgmt", "tailscale"]
  allow_transfer = []
  allow_update   = ["ddns"]
  notify         = false

  depends_on = [
    bind9_acl.mgmt,
    bind9_acl.prod,
    bind9_acl.tailscale,
    bind9_acl.ddns,
  ]
}

# -----------------------------------------------------------------------------
# PTR Records - Reverse zone
# -----------------------------------------------------------------------------

resource "bind9_record" "ptr_ns1_reverse_prod" {
  zone    = bind9_zone.reverse_10_20_0.name
  name    = "100"
  type    = "PTR"
  ttl     = 300
  records = ["ns1.prod.c4pt41nr3x.xyz."]
}

# -----------------------------------------------------------------------------
# DNSSEC
# -----------------------------------------------------------------------------

# resource "bind9_dnssec_key" "ksk" {
#   zone      = bind9_zone.prod_c4pt41nr3x_xyz_lan.name
#   key_type  = "KSK"
#   algorithm = 13 # ECDSAP256SHA256
#   ttl       = 3600
# }

# # Generate ZSK (Zone Signing Key)
# resource "bind9_dnssec_key" "zsk" {
#   zone      = bind9_zone.prod_c4pt41nr3x_xyz_lan.name
#   key_type  = "ZSK"
#   algorithm = 13 # ECDSAP256SHA256
#   ttl       = 300
#   sign_zone = true

#   depends_on = [bind9_dnssec_key.ksk]
# }
