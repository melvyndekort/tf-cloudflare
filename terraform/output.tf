output "cloudflare_account_id" {
  value     = local.secrets.cloudflare.account_id
  sensitive = true
}

output "cloudflare_email" {
  value     = local.secrets.cloudflare.email
  sensitive = true
}

output "cloudflare_api_key" {
  value     = local.secrets.cloudflare.api_key
  sensitive = true
}

output "mdekort_zone_id" {
  value = cloudflare_zone.mdekort.id
}

output "melvyn_dev_zone_id" {
  value = cloudflare_zone.melvyn_dev.id
}

output "dekort_dev_zone_id" {
  value = cloudflare_zone.dekort_dev.id
}

output "mdekort_users_group_id" {
  value = cloudflare_zero_trust_access_group.mdekort_users.id
}

output "melvyn_only_group_id" {
  value = cloudflare_zero_trust_access_group.melvyn_only.id
}

output "api_token_minecraft" {
  value     = cloudflare_api_token.minecraft.value
  sensitive = true
}

output "api_token_lmgateway" {
  value     = cloudflare_api_token.lmgateway.value
  sensitive = true
}

output "api_token_tf_aws" {
  value     = cloudflare_api_token.tf_aws.value
  sensitive = true
}

output "api_token_traefik" {
  value     = cloudflare_api_token.traefik.value
  sensitive = true
}

output "api_token_example" {
  value     = cloudflare_api_token.example.value
  sensitive = true
}

output "api_token_assets" {
  value     = cloudflare_api_token.assets.value
  sensitive = true
}

output "api_token_cheatsheets" {
  value     = cloudflare_api_token.cheatsheets.value
  sensitive = true
}

output "api_token_ignition" {
  value     = cloudflare_api_token.ignition.value
  sensitive = true
}

output "api_token_mdekort_nl" {
  value     = cloudflare_api_token.mdekort_nl.value
  sensitive = true
}

output "api_token_melvyn_dev" {
  value     = cloudflare_api_token.melvyn_dev.value
  sensitive = true
}

output "api_token_mta_sts" {
  value     = cloudflare_api_token.mta_sts.value
  sensitive = true
}

output "api_token_startpage" {
  value     = cloudflare_api_token.startpage.value
  sensitive = true
}

output "api_token_network_monitor" {
  value     = cloudflare_api_token.network_monitor.value
  sensitive = true
}

output "api_token_pihole_1" {
  value     = cloudflare_api_token.pihole_1.value
  sensitive = true
}

output "api_token_tf_email" {
  value     = cloudflare_api_token.tf_email.value
  sensitive = true
}

output "api_token_hermes_agent" {
  value     = cloudflare_api_token.hermes_agent.value
  sensitive = true
}

output "api_token_hermes_agent_readonly" {
  value     = cloudflare_api_token.hermes_agent_readonly.value
  sensitive = true
}

output "github_actions_client_id" {
  value = cloudflare_zero_trust_access_service_token.github_actions.client_id
}

output "github_actions_client_secret" {
  value     = cloudflare_zero_trust_access_service_token.github_actions.client_secret
  sensitive = true
}

output "grafana_cloud_client_id" {
  value = cloudflare_zero_trust_access_service_token.grafana_cloud.client_id
}

output "grafana_cloud_client_secret" {
  value     = cloudflare_zero_trust_access_service_token.grafana_cloud.client_secret
  sensitive = true
}

output "hermes_agent_client_id" {
  value = cloudflare_zero_trust_access_service_token.hermes_agent.client_id
}

output "hermes_agent_client_secret" {
  value     = cloudflare_zero_trust_access_service_token.hermes_agent.client_secret
  sensitive = true
}
# Tunnel outputs
output "tunnel_token" {
  description = "Cloudflare tunnel token for --token-file"
  value = {
    AccountTag   = local.account_id
    TunnelSecret = random_id.tunnel_secret.b64_std
    TunnelID     = cloudflare_zero_trust_tunnel_cloudflared.main.id
  }
  sensitive = true
}

output "tunnel_id" {
  description = "Cloudflare tunnel id"
  value       = cloudflare_zero_trust_tunnel_cloudflared.main.id
}

output "tunnel_cname" {
  description = "Cloudflare tunnel CNAME"
  value       = "${cloudflare_zero_trust_tunnel_cloudflared.main.id}.cfargotunnel.com"
}

output "mail_tunnel_token" {
  description = "Credentials for the dedicated mail tunnel (same shape as tunnel_token)"
  value = {
    AccountTag   = local.account_id
    TunnelSecret = random_id.mail_tunnel_secret.b64_std
    TunnelID     = cloudflare_zero_trust_tunnel_cloudflared.mail.id
  }
  sensitive = true
}

output "mail_tunnel_id" {
  description = "Cloudflare tunnel id of the dedicated mail tunnel"
  value       = cloudflare_zero_trust_tunnel_cloudflared.mail.id
}

output "mail_tunnel_cname" {
  description = "CNAME target of the dedicated mail tunnel"
  value       = "${cloudflare_zero_trust_tunnel_cloudflared.mail.id}.cfargotunnel.com"
}

output "virtual_network_id" {
  description = "Virtual network ID for WARP routing"
  value       = cloudflare_zero_trust_tunnel_cloudflared_virtual_network.home_network.id
}

output "warp_enrolled_posture_rule_id" {
  description = "Device posture rule id for 'device is WARP-enrolled', for use in consumer repos' Access policies"
  value       = cloudflare_zero_trust_device_posture_rule.warp_enrolled.id
}

output "home_ipv4" {
  description = "Public IPv4 address of the home network"
  value       = local.home_ipv4
}

output "compute1_ipv6" {
  description = "Public IPv6 address of compute-1"
  value       = local.compute1_ipv6
}
