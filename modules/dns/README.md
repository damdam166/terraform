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

### EOF
