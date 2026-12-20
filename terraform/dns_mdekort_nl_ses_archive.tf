resource "cloudflare_dns_record" "mdekort_ses_archive_mx" {
  zone_id  = cloudflare_zone.mdekort.id
  name     = "sent-archive"
  type     = "MX"
  ttl      = 300
  priority = 10
  content  = "inbound-smtp.eu-west-1.amazonaws.com"

  lifecycle {
    ignore_changes = [comment_modified_on, created_on, modified_on, proxiable, tags_modified_on]
  }
}

resource "cloudflare_dns_record" "mdekort_ses_archive_verification" {
  zone_id = cloudflare_zone.mdekort.id
  name    = "_amazonses.sent-archive"
  type    = "TXT"
  ttl     = 300
  content = "\"${data.terraform_remote_state.tf_email.outputs.archive_domain_verification_token}\""

  lifecycle {
    ignore_changes = [comment_modified_on, created_on, modified_on, proxiable, tags_modified_on]
  }
}
