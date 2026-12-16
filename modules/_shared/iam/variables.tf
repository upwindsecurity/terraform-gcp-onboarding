### region google

variable "google_service_account_display_name" {
  description = "Display name for the management service account"
  type        = string
}

### endregion google

### region secrets

variable "upwind_client_id" {
  description = "The client ID used for authentication with the Upwind Authorization Service. Required unless is_saas is true."
  type        = string
  default     = ""

  validation {
    condition     = var.is_saas || (var.upwind_client_id != null && var.upwind_client_id != "")
    error_message = "The Upwind client ID must not be null or empty, unless is_saas is true."
  }
}

variable "upwind_client_secret" {
  description = "The client secret for authentication with the Upwind Authorization Service. Not required when is_saas is true or upwind_client_secret_id references an existing secret."
  type        = string
  sensitive   = true
  ephemeral   = true
  default     = ""

  validation {
    condition     = var.is_saas || var.upwind_client_secret_id != "" || (var.upwind_client_secret != null && var.upwind_client_secret != "")
    error_message = "The Upwind client secret must not be null or empty, unless is_saas is true or upwind_client_secret_id is set to reference an existing secret."
  }
  validation {
    condition     = var.create_secret_versions || var.upwind_client_secret == ""
    error_message = "Use upwind_client_secret_id instead of upwind_client_secret when create_secret_versions is false."
  }

}

variable "upwind_client_secret_id" {
  description = "The ID of an existing Secret Manager secret that already contains the Upwind client secret. When set, this module will not create or manage a secret or secret version for the Upwind client secret (so the Terraform identity applying this module never needs secretmanager.versions.add) and will only reference the existing secret for IAM access grants. The secret must already exist and must follow this module's naming convention: 'upwind-client-secret-<resource_suffix_hyphen>' (derived from upwind_organization_id and resource_suffix). Ignored when is_saas is true."
  type        = string
  default     = ""

  validation {
    condition     = var.upwind_client_secret_id == "" || var.upwind_client_secret_id == "upwind-client-secret-${local.resource_suffix_hyphen}"
    error_message = "upwind_client_secret_id must follow the naming convention 'upwind-client-secret-${local.resource_suffix_hyphen}' (derived from upwind_organization_id and resource_suffix). Expected 'upwind-client-secret-${local.resource_suffix_hyphen}', got '${var.upwind_client_secret_id}'."
  }
}

variable "scanner_client_id" {
  description = "The client ID used for authentication with the Upwind Cloudscanner Service. Required when enable_cloudscanners is true, unless is_saas is true."
  type        = string
  default     = ""

  validation {
    condition     = !var.enable_cloudscanners || var.is_saas || (var.scanner_client_id != null && var.scanner_client_id != "")
    error_message = "The Upwind scanner client ID must be provided when cloudscanners are enabled, unless is_saas is true."
  }
}

variable "scanner_client_secret" {
  description = "The client secret for authentication with the Upwind Cloudscanner Service. Required when enable_cloudscanners is true, unless is_saas is true or scanner_client_secret_id references an existing secret."
  type        = string
  sensitive   = true
  ephemeral   = true
  default     = ""

  validation {
    condition     = !var.enable_cloudscanners || var.is_saas || var.scanner_client_secret_id != "" || (var.scanner_client_secret != null && var.scanner_client_secret != "")
    error_message = "The Upwind scanner client secret must be provided when cloudscanners are enabled, unless is_saas is true or scanner_client_secret_id is set to reference an existing secret."
  }
  validation {
    condition     = var.create_secret_versions || var.scanner_client_secret == ""
    error_message = "Use scanner_client_secret_id instead of scanner_client_secret when create_secret_versions is false."
  }

}

variable "scanner_client_secret_id" {
  description = "The ID of an existing Secret Manager secret that already contains the Upwind Cloudscanner client secret. When set, this module will not create or manage a secret or secret version for the scanner client secret (so the Terraform identity applying this module never needs secretmanager.versions.add) and will only reference the existing secret for IAM access grants. The secret must already exist and must follow this module's naming convention: 'upwind-scanner-client-secret-<resource_suffix_hyphen>' (derived from upwind_organization_id and resource_suffix). Only relevant when enable_cloudscanners is true and is_saas is false."
  type        = string
  default     = ""

  validation {
    condition     = var.scanner_client_secret_id == "" || var.scanner_client_secret_id == "upwind-scanner-client-secret-${local.resource_suffix_hyphen}"
    error_message = "scanner_client_secret_id must follow the naming convention 'upwind-scanner-client-secret-${local.resource_suffix_hyphen}' (derived from upwind_organization_id and resource_suffix). Expected 'upwind-scanner-client-secret-${local.resource_suffix_hyphen}', got '${var.scanner_client_secret_id}'."
  }
}

variable "create_secret_versions" {
  description = "Write secret versions for the client IDs, labels marker and configuration document. Set to false if the Terraform identity may not hold secretmanager.versions.add; then pass the client secrets via *_secret_id and add the remaining versions yourself (see output upwind_configuration_payload)."
  type        = bool
  default     = true
}

variable "secret_replication_locations" {
  description = "Regions for user-managed Secret Manager replication of the Upwind credential secrets. Leave empty for automatic (global) replication. Set this only when the target org policy constraints/gcp.resourceLocations blocks global secrets; replication is immutable, so this must be set at onboarding time and cannot be changed on already-deployed secrets without destroying and recreating them."
  type        = list(string)
  default     = []

  validation {
    condition     = alltrue([for r in var.secret_replication_locations : can(regex("^[a-z]+-[a-z0-9]+$", r))])
    error_message = "Each replication location must be a valid GCP region (e.g. us-central1, europe-west1)."
  }
}

# endregion secrets

# region workload identity federation
variable "workload_identity_pool_project" {
  description = "The project where the workload identity pool is created. Defaults to the orchestrator project if not specified."
  type        = string
  default     = ""

  validation {
    condition     = var.workload_identity_pool_project == "" || can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.workload_identity_pool_project))
    error_message = "The Workload Identity Pool project ID must be 6-30 characters, lowercase letters, numbers or hyphens, must start with a letter, and cannot end with a hyphen."
  }
}

# endregion workload identity federation

# region upwind

variable "upwind_organization_id" {
  description = "The identifier of the Upwind organization to integrate with."
  type        = string

  validation {
    condition     = can(regex("org_[a-zA-Z0-9]{1,}", var.upwind_organization_id))
    error_message = "The Upwind organization ID must start with 'org_' followed by alphanumeric characters."
  }
}

variable "upwind_orchestrator_project" {
  description = "The orchestrator project where Upwind resources are created."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.upwind_orchestrator_project))
    error_message = "The Upwind orchestrator project ID must be 6-30 characters, lowercase letters, numbers or hyphens, must start with a letter, and cannot end with a hyphen."
  }
}

variable "resource_suffix" {
  description = "The suffix to append to all resources created by this module."
  type        = string
  default     = ""

  validation {
    condition     = can(regex("^[a-zA-Z0-9]{0,10}$", var.resource_suffix))
    error_message = "The resource suffix must be alphanumeric and cannot exceed 10 characters."
  }
}

variable "enable_cloudscanners" {
  description = "Enable CloudScanner resources"
  type        = bool
  default     = true
}

variable "enable_cloudscanner_deployment_role" {
  description = "Create the CloudScannerDeploymentRole and grant it to the management service account, so Upwind deploys the CloudScanners. Set to false to deploy them yourself with the terraform-google-cloudscanner module: every other CloudScanner IAM resource is still created, and Upwind reports the organization as self-managed. Only relevant when enable_cloudscanners is true and is_saas is false."
  type        = bool
  default     = true
}

variable "is_saas" {
  description = "Run CloudScanners in SaaS mode: Upwind hosts the scanners and deploys nothing in the orchestrator project. Omits the CloudScanner and scaler service accounts, the deployment-only roles, the Upwind and scanner credential secrets and the labels secret. The Upwind-hosted scanner impersonates the management service account instead, which receives the CloudScanner roles."
  type        = bool
  default     = false

  validation {
    condition     = !var.is_saas || var.enable_cloudscanners
    error_message = "is_saas requires enable_cloudscanners to be true."
  }
}

variable "workload_identity_saas_subject" {
  description = "The numeric unique ID of the Upwind-hosted CloudScanner service account allowed to impersonate the management service account. Required when is_saas is true."
  type        = string
  default     = ""

  validation {
    condition     = !var.is_saas || can(regex("^[0-9]+$", var.workload_identity_saas_subject))
    error_message = "workload_identity_saas_subject must be the numeric unique ID of a service account when is_saas is true."
  }
}

variable "onboarding_module" {
  description = "The onboarding submodule calling this one. Not used for any resource creation - only recorded in the upwind-configuration secret, so Upwind can tell how the organization was onboarded."
  type        = string

  validation {
    condition     = contains(["organization", "folder", "multiproject"], var.onboarding_module)
    error_message = "onboarding_module must be one of organization, folder or multiproject."
  }
}

variable "enable_dspm_scanning" {
  description = "Enable DSPM scanning by cloud scanners. Not used for any resource creation in this module - only recorded in the upwind-configuration secret for discovery."
  type        = bool
  default     = false
}

variable "is_dev" {
  description = "Flag to indicate if the environment is a development environment."
  type        = bool
  default     = false
}

variable "workload_identity_trusted_account" {
  type        = string
  description = "The account ID of the trusted account for Workload Identity Federation."

  validation {
    condition     = can(regex("^[0-9]{12}$", var.workload_identity_trusted_account))
    error_message = "The workload identity trusted account must be a 12-digit number."
  }
}

variable "workload_identity_trusted_partition" {
  type        = string
  description = "The AWS partition of the trusted account for Workload Identity Federation: aws for commercial regions, aws-us-gov for GovCloud."
  default     = "aws"

  validation {
    condition     = contains(["aws", "aws-us-gov"], var.workload_identity_trusted_partition)
    error_message = "The workload identity trusted partition must be aws or aws-us-gov."
  }
}

variable "labels" {
  description = "A map of labels to apply to all resources"
  type        = map(string)
  default     = {}

  validation {
    condition = alltrue([
      for k, v in var.labels :
      can(regex("^[a-z0-9_-]{1,63}$", k)) && can(regex("^[a-z0-9_-]{0,63}$", v))
    ])
    error_message = "Invalid labels found: ${join(", ", [for k, v in var.labels : !can(regex("^[a-z0-9_-]{1,63}$", k)) || !can(regex("^[a-z0-9_-]{0,63}$", v)) ? "'${k}=${v}'" : ""])}. Label keys must be 1-63 characters and label values must be 0-63 characters of lowercase letters, numbers, underscores, or hyphens."
  }
}

variable "default_labels" {
  description = "Default labels applied to all resources (can be overridden)"
  type        = map(string)
  default = {
    managed_by = "terraform"
    component  = "upwind"
  }
  validation {
    condition = alltrue([
      for k, v in var.default_labels :
      can(regex("^[a-z0-9_-]{1,63}$", k)) && can(regex("^[a-z0-9_-]{0,63}$", v))
    ])
    error_message = "Invalid default labels found: ${join(", ", [for k, v in var.default_labels : !can(regex("^[a-z0-9_-]{1,63}$", k)) || !can(regex("^[a-z0-9_-]{0,63}$", v)) ? "'${k}=${v}'" : ""])}. Label keys must be 1-63 characters and label values must be 0-63 characters of lowercase letters, numbers, underscores, or hyphens."
  }
}

# endregion upwind
