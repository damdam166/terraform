# Terraform

Infrastructure as Code of my homelab.

- Provider: Proxmox
- Related to: Mostly VMs
- Tool: Opentofu (open fork of Terraform. Hashicorp changed the license...)
- Backend: gitea, using an encrypted Terraform package registry for the state
- Gitops: gitea workflows with gitea actions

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

### EOF
