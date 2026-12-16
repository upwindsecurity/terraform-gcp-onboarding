module "iam" {
  source = "../_shared/iam"

  onboarding_module = "organization"

  upwind_organization_id       = var.upwind_organization_id
  upwind_orchestrator_project  = var.upwind_orchestrator_project
  upwind_client_id             = var.upwind_client_id
  upwind_client_secret         = var.upwind_client_secret
  upwind_client_secret_id      = var.upwind_client_secret_id
  scanner_client_id            = var.scanner_client_id
  scanner_client_secret        = var.scanner_client_secret
  scanner_client_secret_id     = var.scanner_client_secret_id
  resource_suffix              = var.resource_suffix
  secret_replication_locations = var.secret_replication_locations
  create_secret_versions       = var.create_secret_versions
  enable_cloudscanners         = var.enable_cloudscanners
  enable_dspm_scanning         = var.enable_dspm_scanning
  is_saas                      = var.is_saas
  enable_snapshot_act_as       = var.enable_snapshot_act_as
  labels                       = var.labels

  enable_cloudscanner_deployment_role = var.enable_cloudscanner_deployment_role
  google_service_account_display_name = var.google_service_account_display_name
  workload_identity_pool_project      = var.workload_identity_pool_project
  workload_identity_trusted_account   = var.workload_identity_trusted_account
  workload_identity_trusted_partition = var.workload_identity_trusted_partition
  workload_identity_saas_subject      = var.workload_identity_saas_subject
  is_dev                              = var.is_dev
}
