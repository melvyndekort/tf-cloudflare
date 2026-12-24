resource "cloudflare_zero_trust_access_identity_provider" "github_oauth" {
  account_id = local.account_id
  name       = "GitHub OAuth"
  type       = "github"

  config = {
    client_id     = local.github_client_id
    client_secret = local.github_client_secret
  }
}

resource "cloudflare_zero_trust_access_identity_provider" "authentik_oidc" {
  account_id = local.account_id
  name       = "Authentik"
  type       = "oidc"

  config = {
    client_id     = local.authentik_client_id
    client_secret = local.authentik_client_secret
    auth_url      = "https://auth.mdekort.nl/application/o/authorize/"
    token_url     = "https://auth.mdekort.nl/application/o/token/"
    certs_url     = "https://auth.mdekort.nl/application/o/cloudflare-zero-trust/jwks/"

    scopes = [
      "openid",
      "email",
      "profile",
    ]
  }
}

resource "cloudflare_zero_trust_access_service_token" "github_actions" {
  account_id = local.account_id
  name       = "Github Actions"
}

resource "cloudflare_zero_trust_access_service_token" "grafana_cloud" {
  account_id = local.account_id
  name       = "Grafana Cloud"
}

resource "cloudflare_zero_trust_access_service_token" "hermes_agent" {
  account_id = local.account_id
  name       = "Hermes Agent"
}

# "Is this device running WARP and enrolled in this org?" — the check that lets
# an Access policy admit a device from any network without it having to match a
# source IP. Lives here rather than in a consumer repo because it is account-
# scoped and shared: hermes-agent is the first user, homelab can reuse it.
resource "cloudflare_zero_trust_device_posture_rule" "warp_enrolled" {
  account_id  = local.account_id
  name        = "WARP enrolled"
  description = "Device is running the WARP client and enrolled in this Zero Trust organisation"
  type        = "warp"
}

resource "cloudflare_zero_trust_access_group" "mdekort_users" {
  account_id = local.account_id
  name       = "mdekort users"

  include = [{
    email_domain = {
      domain = "mdekort.nl"
    }
  }]
}

# Melvyn only - for admin/infra apps (Portainer, Linkding, Apprise, the
# Hermes Agent dashboard/API) that the rest of the family must not reach,
# unlike mdekort_users above which is deliberately domain-wide for the
# family-email apps (WARP enrollment, SnappyMail).
resource "cloudflare_zero_trust_access_group" "melvyn_only" {
  account_id = local.account_id
  name       = "melvyn only"

  include = [{
    email = {
      email = "melvyn@mdekort.nl"
    }
  }]
}

# Controls who can enroll a device in WARP / consume a Zero Trust seat.
# Cloudflare auto-creates one "warp" app per account; import it, don't apply
# fresh (see PR description).
resource "cloudflare_zero_trust_access_policy" "warp_enrollment" {
  account_id = local.account_id
  name       = "Allow known users"
  decision   = "allow"

  include = [{
    group = {
      id = cloudflare_zero_trust_access_group.mdekort_users.id
    }
  }]
}

resource "cloudflare_zero_trust_access_application" "warp_login" {
  account_id                = local.account_id
  type                      = "warp"
  name                      = "Warp Login App"
  allowed_idps              = [cloudflare_zero_trust_access_identity_provider.authentik_oidc.id]
  auto_redirect_to_identity = true

  policies = [{
    id         = cloudflare_zero_trust_access_policy.warp_enrollment.id
    precedence = 1
  }]
}

# SnappyMail webmail (mail.mdekort.nl) — replaces Authentik's Traefik
# forward-auth middleware for this app. Access authenticates via the same
# Authentik OIDC IdP and passes the identity to SnappyMail's proxy-auth
# plugin in the Cf-Access-Authenticated-User-Email header (family-email
# plan doc §6.10). The app has no published host port and is reachable
# only through the existing "mdekort" tunnel, so Access is the only gate.
resource "cloudflare_zero_trust_access_policy" "snappymail_family" {
  account_id = local.account_id
  name       = "Allow family"
  decision   = "allow"

  include = [{
    group = {
      id = cloudflare_zero_trust_access_group.mdekort_users.id
    }
  }]
}

resource "cloudflare_zero_trust_access_application" "snappymail" {
  account_id                = local.account_id
  type                      = "self_hosted"
  name                      = "SnappyMail"
  domain                    = "mail.mdekort.nl"
  session_duration          = "24h"
  allowed_idps              = [cloudflare_zero_trust_access_identity_provider.authentik_oidc.id]
  auto_redirect_to_identity = true

  policies = [{
    id         = cloudflare_zero_trust_access_policy.snappymail_family.id
    precedence = 1
  }]
}
