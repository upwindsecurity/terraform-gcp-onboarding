mock_provider "google" {}

variables {
  onboarding_module                   = "organization"
  upwind_organization_id              = "org_knNDkklPjw0zavca"
  upwind_client_id                    = "client"
  upwind_client_secret                = "secret"
  scanner_client_id                   = "scanner-client"
  scanner_client_secret               = "scanner-secret"
  upwind_orchestrator_project         = "orchestrator"
  workload_identity_trusted_account   = "123456789012"
  google_service_account_display_name = "Upwind"
}

run "commercial_partition_is_the_default" {
  command = plan

  assert {
    condition     = google_iam_workload_identity_pool_provider.aws.attribute_condition == "assertion.account == '123456789012' && assertion.arn == 'arn:aws:sts::123456789012:assumed-role/upwind-gcp/org_knNDkklPjw0zavca'"
    error_message = "the default must keep the commercial arn:aws: condition, so existing providers do not change"
  }
}

run "govcloud_partition_is_used_in_the_arn" {
  command = plan

  variables {
    workload_identity_trusted_partition = "aws-us-gov"
  }

  assert {
    condition     = google_iam_workload_identity_pool_provider.aws.attribute_condition == "assertion.account == '123456789012' && assertion.arn == 'arn:aws-us-gov:sts::123456789012:assumed-role/upwind-gcp/org_knNDkklPjw0zavca'"
    error_message = "a GovCloud trusted account must be matched on its arn:aws-us-gov: session ARN"
  }
}

run "unknown_partition_is_rejected" {
  command = plan

  variables {
    workload_identity_trusted_partition = "aws-cn"
  }

  expect_failures = [var.workload_identity_trusted_partition]
}
