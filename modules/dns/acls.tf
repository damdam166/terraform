# =============================================================================
# Access Control Lists (ACLs)
# =============================================================================

# TSIG key for dynamic DNS updates (used by bind9 provider API)
resource "bind9_acl" "ddns" {
  name = "ddns"
  entries = [
    "key \"ddns-key\"",
  ]
  comment = "Dynamic DNS update key"
}

resource "bind9_acl" "lan" {
  name = "lan"
  entries = [
    "10.10.0.0/16",
    "127.0.0.1",
  ]
  comment = "Local LAN networks"
}

resource "bind9_acl" "prod" {
  name = "prod"
  entries = [
    "10.20.0.0/16",
    "127.0.0.1",
  ]
  comment = "Local PROD networks"
}

resource "bind9_acl" "mgmt" {
  name = "mgmt"
  entries = [
    "10.50.0.0/16",
    "127.0.0.1",
  ]
  comment = "Local MGMT networks"
}

resource "bind9_acl" "tailscale" {
  name = "tailscale"
  entries = [
    "100.64.0.0/10",
  ]
  comment = "Tailscale overlay network (CGNAT 100.64.0.0/10)"
}
