resource "cloudflare_dns_record" "mdekort_ses_verification" {
  zone_id = cloudflare_zone.mdekort.id
  name    = "_amazonses"
  type    = "TXT"
  ttl     = 300
  content = "\"${data.terraform_remote_state.tf_email.outputs.domain_verification_token}\""

  lifecycle {
    ignore_changes = [comment_modified_on, created_on, modified_on, proxiable, tags_modified_on]
  }
}

resource "cloudflare_dns_record" "mdekort_ses_dkim" {
  count = 3

  zone_id = cloudflare_zone.mdekort.id
  name    = "${data.terraform_remote_state.tf_email.outputs.domain_dkim_tokens[count.index]}._domainkey"
  type    = "CNAME"
  ttl     = 300
  proxied = false
  content = "${data.terraform_remote_state.tf_email.outputs.domain_dkim_tokens[count.index]}.dkim.amazonses.com"

  lifecycle {
    ignore_changes = [comment_modified_on, created_on, modified_on, proxiable, tags_modified_on]
  }
}
