removed {
  from = cloudflare_dns_record.mdekort_ses_test_mx

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_dns_record.mdekort_ses_test_verification

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_dns_record.mdekort_ses_test_dkim

  lifecycle {
    destroy = false
  }
}
