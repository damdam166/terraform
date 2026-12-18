# Modules - DNS

A terraform module for my DNS servers.

based on 
[***this goat***](https://blog.devgenius.io/automating-bind9-dns-management-from-manual-configs-to-infrastructure-as-code-84292214b5a5).

## The nesting problem

I use LXC containers instead of VMs for hosting the bind9-api service.
The template I use is based on a recent version of systemd, 
which requires 
[***the nesting feature***](https://diymediaserver.com/post/2026/proxmox-lxc-nesting-systemd-warning/).

Problem:

```bash
module.dns-app01.proxmox_virtual_environment_container.generic-lxc: Modifying... [id=8101]
╷
│ Error: All attempts fail:
│ #1: received an HTTP 403 response - Reason: Permission check failed (changing feature flags (except nesting) is only allowed for root@pam)
│
│   with module.dns-app01.proxmox_virtual_environment_container.generic-lxc,
│   on modules/dns/main.tf line 27, in resource "proxmox_virtual_environment_container" "generic-lxc":
│   27: resource "proxmox_virtual_environment_container" "generic-lxc" {
│
╵
```

SO, my terraform proxmox token needs to have the admin permissions, XD!
Fuck systemd.

## Still to do

- The `allow-query` parameter per zone seems not to be taken into account.
(I can fetch some records of the LAN zone, from the PROD vlan..)

- The `dnssec` is not working (using Python3.12 (the example used Python3.11)):

```bash
OpenTofu used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

OpenTofu will perform the following actions:

  # module.dns-app01.bind9_dnssec_key.ksk will be created
  + resource "bind9_dnssec_key" "ksk" {
      + algorithm  = 13
      + bits       = (known after apply)
      + ds_records = (known after apply)
      + flags      = (known after apply)
      + id         = (known after apply)
      + key_tag    = (known after apply)
      + key_type   = "KSK"
      + public_key = (known after apply)
      + state      = (known after apply)
      + ttl        = 3600
      + zone       = "local.c4pt41nr3x.xyz"
    }

  # module.dns-app01.bind9_dnssec_key.zsk will be created
  + resource "bind9_dnssec_key" "zsk" {
      + algorithm  = 13
      + bits       = (known after apply)
      + ds_records = (known after apply)
      + flags      = (known after apply)
      + id         = (known after apply)
      + key_tag    = (known after apply)
      + key_type   = "ZSK"
      + public_key = (known after apply)
      + sign_zone  = true
      + state      = (known after apply)
      + ttl        = 300
      + zone       = "local.c4pt41nr3x.xyz"
    }

Plan: 2 to add, 0 to change, 0 to destroy.
module.dns-app01.bind9_dnssec_key.ksk: Creating...
╷
│ Error: Error Creating DNSSEC Key
│
│   with module.dns-app01.bind9_dnssec_key.ksk,
│   on modules/dns/zone-local.tf line 131, in resource "bind9_dnssec_key" "ksk":
│  131: resource "bind9_dnssec_key" "ksk" {
│
│ Could not create DNSSEC key: API error 422: {"detail":[{"type":"missing","loc":["body","zone"],"msg":"Field
│ required","input":{"key_type":"KSK","algorithm":13,"ttl":3600},"url":"https://errors.pydantic.dev/2.5/v/missing"}]}
```

The creator seems not to accept the creation of issues on his repo,
I will fix the bugs internally when I have the time.

### EOF
