# Terraform

Infrastructure as Code of my homelab.

- Provider: Proxmox
- Related to: Mostly VMs
- Tool: Opentofu (open fork of Terraform. Hashicorp changed the license...)
- Backend: gitea, using an encrypted Terraform package registry for the state
- Gitops: gitea workflows with gitea actions and ArgoCD for the (see next one)
- Kubernetes cluster: Talos with Cilium as a CNI
- Identity Provider: Keycloak the goat (but selfhosted somewhere else)

## Why Opentofu is cool

It provides encryption over the terraform state files.
Terraform is not doing it btw.

## Init

You can't use variables in the `backend` block
for the remote state registry configuration.

Here is a little workaround:

```bash
cd environment/prod/
cp env.example.sh env.sh # Edit, you will need a user in your git(ea) orga.
source env.sh
```

Then, don't forget to import the environment file:

```bash
cd terraform/
tofu init -var-file=environment/prod/terraform.auto.tfvars -auto-approve
tofu plan -var-file=environment/prod/terraform.auto.tfvars
tofu apply -auto-approve -var-file=environment/prod/terraform.auto.tfvars
```

## Modules description

1. `modules/dns`: for the dns.

2. `modules/talos`: for the kubernetes cluster.

3. `modules/misc`: for the other VMs like gitea-runners, agents, sandboxes.

## The order is very important

1. The LXC container that is used for the DNS server needs to be provisioned
by the related ansible skill from 
https://gitea.server.local.c4pt41nr3x.xyz/gitops/ansible

```bash
1. Apply the LXC first.
tofu apply -auto-approve \
    -target=module.dns-app01.proxmox_virtual_environment_container.generic-lxc
    -var-file=environment/prod/terraform.auto.tfvars

2. Then use the Ansible playbook.

3. do whatever.
tofu apply -auto-approve -var-file=environment/prod/terraform.auto.tfvars
```

2. It is also important to install a CNI to the kubernetes cluster after
terraform is done, follow the steps at `./modules/talos/README.md`.
It would also be interesting to modify the Cilium config file for defining the
Load Balancer IP Pool.

### EOF
