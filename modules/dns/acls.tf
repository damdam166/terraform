# =============================================================================
# Access Control Lists (ACLs)
# =============================================================================

resource "bind9_acl" "lan" {
  name    = "lan"
  entries = [
    "10.10.0.0/16",
    "127.0.0.1",
  ]
  comment = "Local LAN networks"
}

resource "bind9_acl" "tailscale" {
  name    = "tailscale"
  entries = [
    "100.64.0.0/10",
  ]
  comment = "Tailscale overlay network (CGNAT 100.64.0.0/10)"
}
