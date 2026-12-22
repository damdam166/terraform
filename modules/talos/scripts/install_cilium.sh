#!/bin/bash

# Ensure to have well configured the kubeconfig first.
# Ensure kubectl is installed.
# Ensure helm is installed.

CILIUM_CONFIG_PATH=${CILIUM_CONFIG_PATH:-../cilium/cilium_config.yaml}
CLUSTER_ENDPOINT_IP=${CLUSTER_ENDPOINT_IP:-10.20.0.10}
CLUSTER_ENDPOINT_PORT=${CLUSTER_ENDPOINT_PORT:-6443}

# Install manually the Gateway CRDs.
kubectl apply -f \
    https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.2.1/standard-install.yaml

sleep 5

# Install Cilium.
helm repo add cilium https://helm.cilium.io/
helm repo update

helm install cilium cilium/cilium \
  --namespace kube-system \
  --version 1.19.2 \
  --set kubeProxyReplacement=true \
  --set k8sServiceHost=${CLUSTER_ENDPOINT_IP} \
  --set k8sServicePort=${CLUSTER_ENDPOINT_PORT} \
  --set l2announcements.enabled=true \
  --set externalIPs.enabled=true \
  --set gatewayAPI.enabled=true \
  --set ipam.mode=kubernetes \
  --set operator.replicas=1 \
  --set securityContext.privileged=true \
  --set crds.enabled=true

# edit: It is done by the ArgoCD repository now.
# Configure Cilium, especially enabling load balancing.
# kubectl apply -f ${CILIUM_CONFIG_PATH}

