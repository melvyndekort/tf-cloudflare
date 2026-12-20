data "terraform_remote_state" "tf_email" {
  backend = "s3"

  config = {
    bucket = "mdekort-tfstate-103975473091"
    key    = "tf-email.tfstate"
    region = "eu-west-1"
  }
}

resource "cloudflare_dns_record" "mdekort_ses_test_mx" {
  zone_id  = cloudflare_zone.mdekort.id
  name     = "test"
  type     = "MX"
  ttl      = 300
  priority = 10
  content  = "inbound-smtp.eu-west-1.amazonaws.com"

  lifecycle {
    ignore_changes = [comment_modified_on, created_on, modified_on, proxiable, tags_modified_on]
  }
}

resource "cloudflare_dns_record" "mdekort_ses_test_verification" {
  zone_id = cloudflare_zone.mdekort.id
  name    = "_amazonses.test"
  type    = "TXT"
  ttl     = 300
  content = "\"${data.terraform_remote_state.tf_email.outputs.test_domain_verification_token}\""

  lifecycle {
    ignore_changes = [comment_modified_on, created_on, modified_on, proxiable, tags_modified_on]
  }
}

resource "cloudflare_dns_record" "mdekort_ses_test_dkim" {
  for_each = toset(data.terraform_remote_state.tf_email.outputs.test_domain_dkim_tokens)

  zone_id = cloudflare_zone.mdekort.id
  name    = "${each.value}._domainkey.test"
  type    = "CNAME"
  ttl     = 300
  proxied = false
  content = "${each.value}.dkim.amazonses.com"

  lifecycle {
    ignore_changes = [comment_modified_on, created_on, modified_on, proxiable, tags_modified_on]
  }
}
