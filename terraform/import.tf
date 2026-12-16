# Temporary: adopts the account's pre-existing WARP Access app/policy into
# state on the next apply. Delete this file once that apply has succeeded.
import {
  to = cloudflare_zero_trust_access_application.warp_login
  id = "accounts/${local.account_id}/88880a0b-761f-469f-9620-db680b28a57c"
}

import {
  to = cloudflare_zero_trust_access_policy.warp_enrollment
  id = "accounts/${local.account_id}/3ff11b86-893f-41ee-92dc-28bc5073bc19"
}
