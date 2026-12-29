removed {
  from = cloudflare_dns_record.mdekort_ses_verification

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_dns_record.mdekort_ses_dkim

  lifecycle {
    destroy = false
  }
}
