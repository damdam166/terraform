# Module - Talos

- Provider: `siderolabs/talos`
- Purpose: Build a kubernetes cluster on my homelab.
- Source: https://olav.ninja/talos-cluster-on-proxmox-with-terraform
- Another source: https://www.jonashietala.se/blog/2026/05/05/planning_my_kubernetes_homelab/

## Current CNI in use

The default CNI on Talos is `Flannel`.
I replaced it by `Cilium.`

By default, after using terraform, the kubernetes cluster will be unhealthy
because the CNI (Flannel) is not created.

That's why after using terraform, it is necesary to also install the custom
CNI which is Flannel, the script is at `scripts/install_cilium.sh`.

```bash
0. Get kubectl cli tool of course

1. Get the kubeconfig after `tofu apply` is done.
mkdir -p ~/.kube
tofu output -raw kubeconfig > ~/.kube/config

CILIUM_CONFIG_PATH=./modules/talos/cilium/cilium_config.yaml \
CLUSTER_ENDPOINT_IP=10.20.0.10 \
CLUSTER_ENDPOINT_PORT=6443 \
    ./modules/talos/scripts/install_cilium.sh
```

### EOF
