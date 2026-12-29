removed {
  from = cloudflare_dns_record.mdekort_ses_archive_mx

  lifecycle {
    destroy = false
  }
}

removed {
  from = cloudflare_dns_record.mdekort_ses_archive_verification

  lifecycle {
    destroy = false
  }
}
