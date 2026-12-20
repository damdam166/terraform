# modules/talos/outputs.tf

# ---------------------------------------------------------------------------
# Get the config files.
# ---------------------------------------------------------------------------

resource "talos_cluster_kubeconfig" "kubeconfig" {
  depends_on           = [talos_machine_bootstrap.bootstrap_first_control_plane]
  client_configuration = talos_machine_secrets.machine_secrets.client_configuration
  node                 = local.node_ips_control_plane[0]
}

output "talosconfig" {
  value     = data.talos_client_configuration.client_config.talos_config
  sensitive = true
}

output "kubeconfig" {
  value     = resource.talos_cluster_kubeconfig.kubeconfig.kubeconfig_raw
  sensitive = true
}

