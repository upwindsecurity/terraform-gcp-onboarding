# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).


## [4.4.4](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v4.4.3...v4.4.4) (2026-12-07)

### Bug Fixes

* **UP-16715:** grant the management account orgpolicy.policy.get and compute.subnetworks.update ([#81](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/81)) ([978bf17](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/978bf170a6f0fb07c90a5ac9154a608c9dd2d80f))

## [4.4.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v4.3.1...v4.4.0) (2026-11-13)

### Features

* **UP-12453:** manage_organization_iam variable to toggle org read a… ([#71](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/71)) ([70c767c](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/70c767c2857aca34709d80efb594c23c654ff58c))

## [4.3.1](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v4.3.0...v4.3.1) (2026-11-05)

### Bug Fixes

* **UP-9379:** Add AU Region to GCP Projects ([#67](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/67)) ([6aeb520](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/6aeb52021427140b6a702e4b42f352134746feca))

## [4.3.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v4.2.0...v4.3.0) (2026-11-03)

### Features

* **UP-12254:** restrict gcp snapshot deleter to upwind snapshot names ([#64](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/64)) ([66fb7f1](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/66fb7f109f91fbbef9c7b70ed840837f51d71e9f))

## [4.2.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v4.1.0...v4.2.0) (2026-10-31)

### Features

* **UP-11822:** option to omit the CloudScanner deployment role ([#62](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/62)) ([2aa7819](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/2aa7819917fcf98c89a0bee63304b094183629bd))

## [4.1.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v4.0.3...v4.1.0) (2026-10-29)

### Features

* **UP-6866:** add SaaS mode for Upwind-hosted CloudScanners ([#54](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/54)) ([faecca7](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/faecca7661bf86551abae470424d2f0eed53995b))

## [4.0.3](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v4.0.2...v4.0.3) (2026-10-29)

### Bug Fixes

* **UP-11953:** apply the labels input to the Upwind secrets ([#58](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/58)) ([1b1051a](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/1b1051a6b55879210ea8c017b923e1fe349d93b5)), closes [#71](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/71)

## [4.0.2](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v4.0.1...v4.0.2) (2026-10-20)

### Bug Fixes

* **UP-10719:** remove vestigial permissions ([#55](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/55)) ([4f29b0b](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/4f29b0b60c9d0bfe6fa99aa493c998ea93920301))

## [4.0.1](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v4.0.0...v4.0.1) (2026-10-05)

### Bug Fixes

* **UP-9052:** stop managing the Cloud Run service agent grant ([#52](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/52)) ([2294bd2](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/2294bd2b71e2b2a3f246559821aa1f0d1e8ea3de))

## [4.0.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.11.1...v4.0.0) (2026-09-30)

### ⚠ BREAKING CHANGES

* this changes the targeted AWS account and includes
the Upwind Organization ID in the session name. Existing deployments
can upgrade, which will temporarily sever connectivity until the
Upwind backend self-heals.

* feat!(UP-5796): workload identity federation ARN assertion ([#32](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/32)) ([64c3705](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/64c3705141f9f9b6ff05449bf0d9e48296e41386))

## [3.11.1](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.11.0...v3.11.1) (2026-09-30)

### Bug Fixes

* **UP-8225:** keep existing v1 secret versions on upgrade ([#48](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/48)) ([1458cd6](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/1458cd6d9918d3a0a92ff956c9d2820bff72766f))

## [3.11.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.10.0...v3.11.0) (2026-09-30)

### Features

* **UP-7861:** remove object read grant from scaler SA ([#43](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/43)) ([6e11f3d](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/6e11f3d19cd4cb603fe4a3180c7b065468daaeb1))

## [3.10.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.9.0...v3.10.0) (2026-09-30)

### Features

* **UP-8114:** support pdcXX Upwind regions and add unit tests ([#42](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/42)) ([618fc2c](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/618fc2cbc1eeda3ba606cb1dd080dccd4d083721))

## [3.9.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.8.0...v3.9.0) (2026-09-30)

### Features

* **UP-8225:** support google provider v8 ([#44](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/44)) ([fb420c6](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/fb420c6011cfbfb45ed5970cf25d5efcb89847d4))

## [3.8.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.7.1...v3.8.0) (2026-09-23)

### Features

* allow skipping secret version creation ([#39](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/39)) ([858dad0](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/858dad03a887e911f57fe86d9fd73407da6d3e8c))

## [3.7.1](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.7.0...v3.7.1) (2026-09-23)

### Bug Fixes

* remove the unused local provider ([#36](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/36)) ([316cae1](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/316cae135a15ad61e0ac85635fa4a43e18181d57))

## [3.7.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.6.1...v3.7.0) (2026-09-22)

### Features

* add support for the pdc02 Upwind region ([#37](https://github.com/upwindsecurity/terraform-gcp-onboarding/issues/37)) ([2b6373b](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/2b6373baef0080a1c2abe4bc16892129e4a2d452))

## [3.6.1](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.6.0...v3.6.1) (2026-09-03)

### Bug Fixes

* **UP-5082:** add cloudscheduler.jobs.update permissions ([c78bcd2](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/c78bcd249890473ab67254c8c032a7f1b7fb633b))
* **UP-5082:** tidy ([d282a4b](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/d282a4b1ac0999a3f6631701e49bfef0032c5592))

## [3.6.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.5.3...v3.6.0) (2026-08-05)

### Features

* **UP-4749:** provide existing secrets by name ([31ea65e](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/31ea65e0bca88f48786edd258104038d75451bff))

## [3.5.3](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.5.2...v3.5.3) (2026-08-03)

### Bug Fixes

* **UP-4651:** ephemeral compatibility for secrets ([75ea7a7](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/75ea7a7cbee5d7dc933513874310de74b955849e))

## [3.5.2](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.5.1...v3.5.2) (2026-07-23)

### Bug Fixes

* ignore changes for workload identity pool provider ID ([a45d6db](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/a45d6db9536eafee9ef640e1f640bddd7aba1352))

## [3.5.1](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.5.0...v3.5.1) (2026-07-21)

### Bug Fixes

* **UP-3791:** remove Upwind client id and client secret regex validation ([22019d9](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/22019d977dde621d952e62670466e47d4c650707))

## [3.5.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.4.0...v3.5.0) (2026-07-08)

### Features

* **UP-3106:** add resourcemanager.organizations.getIamPolicy for Audit Logs functionality ([0dd5d2a](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/0dd5d2adec103eb5ea6fa3dd834e2c0d29dddc0c))

## [3.4.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.3.0...v3.4.0) (2026-06-30)

### Features

* **UP-2741:** support user-managed secret replication regions ([5f0e83a](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/5f0e83aba4c701c127b4ae551172dc4c0978dd55))

## [3.3.0](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.2.5...v3.3.0) (2026-06-24)

### Features

* **UP-2468:** Renaming WIF pool and provider to include full org IDs ([43b3b58](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/43b3b589957e919f32b798f1663e0311f9ed4401))

### Changed

* **BREAKING:** WIF pool and provider IDs now use the full sanitized Upwind organization ID instead of the last five characters:
  * Pool: `{org_id}-{YYYYMMDD-hhmm}` (was `upwind-{org_id_truncated}-pool-{YYYYMMDD-hhmm}`)
  * Provider: `{org_id}-aws` (was `upwind-{org_id_truncated}-aws-provider`)
  * `{org_id}` is the `upwind_organization_id` with the `org_` prefix removed and lowercased.
  * Existing pools are not renamed (`workload_identity_pool_id` is ignored after creation); new applies create a provider with the updated ID.

## [3.2.5](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.2.4...v3.2.5) (2026-06-22)

### Bug Fixes

* **UP-2419:** adding the ap region descriptions and validation ([c73a53f](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/c73a53f2138d60907bae47297a6c55cf3d23aaa4))
* **UP-2419:** adding the ap region descriptions and validation ([991ce4e](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/991ce4eedbc2dc170a4842b92c75f92cefe13c07))

## [3.2.4](https://github.com/upwindsecurity/terraform-gcp-onboarding/compare/v3.2.3...v3.2.4) (2026-06-11)

### Bug Fixes

* **UP-2113:** Update iamServiceAccounts.actAs to true and add validation ([17a2f5e](https://github.com/upwindsecurity/terraform-gcp-onboarding/commit/17a2f5e1d9f30144305e5a26ef1737e6002dcf04))

## [3.2.3](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.2.2...v3.2.3) (2026-06-10)

### Bug Fixes

* **UP-1767:** make iam.serviceAccounts.actAs optional for snapshotting ([#12](https://github.com/upwindsecurity/terraform-google-onboarding/issues/12)) ([36fa393](https://github.com/upwindsecurity/terraform-google-onboarding/commit/36fa393eaa0f6d0dd3b24dad73d703a7d83ff179))

## [3.2.2](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.2.1...v3.2.2) (2026-05-12)

### Bug Fixes

* **AG-8744:** fix ambiguous move statements ([#10](https://github.com/upwindsecurity/terraform-google-onboarding/issues/10)) ([8711f6e](https://github.com/upwindsecurity/terraform-google-onboarding/commit/8711f6ec7ea4b9000dfdf29799243c6078353fe8))

## [3.2.1](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.2.0...v3.2.1) (2026-05-11)

### Bug Fixes

* **UP-730:** prevent race condition in IAM policy updates causing role removal ([#8](https://github.com/upwindsecurity/terraform-google-onboarding/issues/8)) ([e08865d](https://github.com/upwindsecurity/terraform-google-onboarding/commit/e08865dca612a0470985a9792c3b1f76849fff9d))
* **UP-730:** upgrade minimum Terraform version from 1.5 to 1.11 across modules ([a3c459f](https://github.com/upwindsecurity/terraform-google-onboarding/commit/a3c459f7eba3f834a15847ce47799029d22a644a))
* **AG-8744:** add validations for upwind and scanner id/secret variables ([f67ee86](https://github.com/upwindsecurity/terraform-google-onboarding/commit/f67ee8614dce316c0902983eb869708af82fdb24))

## [3.2.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.1.9...v3.2.0) (2026-05-01)

### Features

* **AG-8744:** require both scanner_client_id and scanner_client_secret when enable_cloudscanners is true ([305b0b9](https://github.com/upwindsecurity/terraform-google-onboarding/commit/305b0b999ac71a0d18d78ff1174c8926e2e986e1))
* **AG-8744:** bump minimum Terraform version from 1.0 to 1.5 ([#5](https://github.com/upwindsecurity/terraform-google-onboarding/issues/5)) ([859f639](https://github.com/upwindsecurity/terraform-google-onboarding/commit/859f639d677f201cb742af39d2ce9e6b83b8c577))

## [3.1.9](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.1.8...v3.1.9) (2026-03-20)

### Bug Fixes

* **AG-4849:** add dependencies for roles to avoid race conditions ([#73](https://github.com/upwindsecurity/terraform-google-onboarding/issues/73)) ([e12c9ba](https://github.com/upwindsecurity/terraform-google-onboarding/commit/e12c9ba8aa49fadd042aa1f324558df57beed13a))

## [3.1.8](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.1.7...v3.1.8) (2026-03-20)

## [3.1.7](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.1.6...v3.1.7) (2026-03-02)

### Bug Fixes

* **AG-4672:** inherit root module provider in gcp onboarding terraform ([#71](https://github.com/upwindsecurity/terraform-google-onboarding/issues/71)) ([6cc8125](https://github.com/upwindsecurity/terraform-google-onboarding/commit/6cc81250006308768642d2859c4cd8a12de6613b)), closes [#68](https://github.com/upwindsecurity/terraform-google-onboarding/issues/68)

## [3.1.6](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.1.5...v3.1.6) (2026-02-25)

### Bug Fixes

* **AG-4659:** Scaler lambda requires compute.instances.delete when it falls back to directly removing vm insances in the clean up job ([#69](https://github.com/upwindsecurity/terraform-google-onboarding/issues/69)) ([4cf0950](https://github.com/upwindsecurity/terraform-google-onboarding/commit/4cf095091c6434652fb06e9b899ad2db0e888261))

## [3.1.5](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.1.4...v3.1.5) (2026-02-12)

### Bug Fixes

* **AG-4576:** use workload_identity_trusted_account for WIF authentication ([#64](https://github.com/upwindsecurity/terraform-google-onboarding/issues/64)) ([67964f4](https://github.com/upwindsecurity/terraform-google-onboarding/commit/67964f4141aeadd5d808769ef64a1c724653de8f))

## [3.1.4](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.1.3...v3.1.4) (2026-01-15)

### Bug Fixes

* **AG-4397:** remove unused local provider ([#59](https://github.com/upwindsecurity/terraform-google-onboarding/issues/59)) ([37ff000](https://github.com/upwindsecurity/terraform-google-onboarding/commit/37ff0001b295f39bbe6444d7ef9467f07713fdf3))

## [3.1.3](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.1.2...v3.1.3) (2025-12-19)

### Bug Fixes

* **AG-0:** add deprecation warning to old project module, support private region in WIF ([8272cf4](https://github.com/upwindsecurity/terraform-google-onboarding/commit/8272cf40cd5a1f93614ac87dee82f354726c778f))

## [3.1.2](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.1.1...v3.1.2) (2025-11-14)

### Bug Fixes

* **AG-0:** add run.jobs.update permission for stack update operations ([#54](https://github.com/upwindsecurity/terraform-google-onboarding/issues/54)) ([acb0278](https://github.com/upwindsecurity/terraform-google-onboarding/commit/acb0278e91939a40cf27fef140d586faab304569))

## [3.1.1](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v3.1.0...v3.1.1) (2025-11-14)

### Bug Fixes

* add missing permissions for certain cases ([#51](https://github.com/upwindsecurity/terraform-google-onboarding/issues/51)) ([41c4793](https://github.com/upwindsecurity/terraform-google-onboarding/commit/41c47931675eb5e1ae56554a2d4c05fee0dca3c0))

## [3.0.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.7.6...v3.0.0) (2025-09-12)

### ⚠ BREAKING CHANGES

* creates a shared module `_shared`, and moves API enablement there.
  Further resources will be moved across in stages.

* chore(AG-3628): remove APIs to rely on external script, move project based roles to shared

* chore(AG-3628): move remaining resources to shared module - secrets and WIF

* chore(AG-3628): add labels by default to applicable resources

* chore(AG-3628): remove unused API variables, other var cleanup

* feat(AG-3628): add folder deployment option

* chore(AG-3628): update READMEs

* chore(AG-3628): add dummy secret with user defined labels for later use

* chore(AG-3628): add missing moved block for compute agent minimal permissions

* chore(AG-3628): add moved blocks for secrets

* feat!(AG-3628): support gcp onboarding at project multiproject and folder level ([#48](https://github.com/upwindsecurity/terraform-google-onboarding/issues/48)) ([0f966f5](https://github.com/upwindsecurity/terraform-google-onboarding/commit/0f966f5276715f5ae21311ab0125531d299cf36f))

## [2.7.4](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.7.3...v2.7.4) (2025-08-19)

### Bug Fixes

* **AG-3477:** missing cloud asset role for customer asset collector ([#43](https://github.com/upwindsecurity/terraform-google-onboarding/issues/43)) ([e157832](https://github.com/upwindsecurity/terraform-google-onboarding/commit/e1578328d6540c3a4bf6e9bf9e7afdfd23ea3086))

## [2.7.3](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.7.2...v2.7.3) (2025-08-12)

### Bug Fixes

* **AG-3477:** add asset viewer role ([#41](https://github.com/upwindsecurity/terraform-google-onboarding/issues/41)) ([a5d5d31](https://github.com/upwindsecurity/terraform-google-onboarding/commit/a5d5d31e0a9c6a8aff9559d85bd5ebea1596e73e))

## [2.7.2](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.7.1...v2.7.2) (2025-08-12)

### Bug Fixes

* **AG-3476:** add folderViewer permissions to management account ([#39](https://github.com/upwindsecurity/terraform-google-onboarding/issues/39)) ([b50810f](https://github.com/upwindsecurity/terraform-google-onboarding/commit/b50810f5db1462bf1247a62505b9cac20a6bb414))

## [2.7.1](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.7.0...v2.7.1) (2025-07-23)

### Bug Fixes

* **AG-3232:** add output for workload identity pool provider full path ([#36](https://github.com/upwindsecurity/terraform-google-onboarding/issues/36)) ([98a7da5](https://github.com/upwindsecurity/terraform-google-onboarding/commit/98a7da512a6613c756c0269c85a1ee27beb9ba78))

## [2.7.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.6.0...v2.7.0) (2025-07-23)

### Features

* **AG-3214:** remove unnecessary IAM write role as all IAM creation is now handled within onboarding ([#35](https://github.com/upwindsecurity/terraform-google-onboarding/issues/35)) ([ebb2202](https://github.com/upwindsecurity/terraform-google-onboarding/commit/ebb2202155a6005897675d31d533bd4077c6fb5a))

## [2.6.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.5.3...v2.6.0) (2025-07-18)

### Features

* **AG-3170:** update for ME region ([#33](https://github.com/upwindsecurity/terraform-google-onboarding/issues/33)) ([2cb8170](https://github.com/upwindsecurity/terraform-google-onboarding/commit/2cb81702ccddf84a784c4373f5b48dc45aa23c35))

## [2.5.3](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.5.2...v2.5.3) (2025-07-01)

### Bug Fixes

* **AG-3041:** add missing instanceGroupManagers.update permission for updating scanners ([#26](https://github.com/upwindsecurity/terraform-google-onboarding/issues/26)) ([49a345b](https://github.com/upwindsecurity/terraform-google-onboarding/commit/49a345bc631aebca17850ec116b17c48872ecc48))

## [2.5.1](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.5.0...v2.5.1) (2025-06-26)

### Bug Fixes

* **AG-2990:** fix role conditions to use extract with template instead of regex ([#21](https://github.com/upwindsecurity/terraform-google-onboarding/issues/21)) ([c588dc9](https://github.com/upwindsecurity/terraform-google-onboarding/commit/c588dc9b4e2b806d53533a588e7534c8ee0d1288))

## [2.5.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.4.3...v2.5.0) (2025-06-26)

### Features

* **AG-2991:** add storage bucket read permissions to management account ([#19](https://github.com/upwindsecurity/terraform-google-onboarding/issues/19)) ([f60be49](https://github.com/upwindsecurity/terraform-google-onboarding/commit/f60be49ef4f6213af50e30675f1e67673e831205))

## [2.4.3](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.4.2...v2.4.3) (2025-06-23)

### Bug Fixes

* **AG-2954:** permissions fixes for scaling and scanning, reorganisation of roles ([#16](https://github.com/upwindsecurity/terraform-google-onboarding/issues/16)) ([0e8bdac](https://github.com/upwindsecurity/terraform-google-onboarding/commit/0e8bdac89be5e9792e8d156a72ea234859936fb5))

## [2.4.2](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.4.1...v2.4.2) (2025-06-18)

### Bug Fixes

* **AG-2937:** fix role name for snapshot reader/writer ([#14](https://github.com/upwindsecurity/terraform-google-onboarding/issues/14)) ([650d41e](https://github.com/upwindsecurity/terraform-google-onboarding/commit/650d41e0017ea8edb40490a231cdf16831185c15))

## [2.4.1](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.4.0...v2.4.1) (2025-06-18)

### Bug Fixes

* **AG-2928:** move disks.createSnapshot permission, fix empty workload ([#12](https://github.com/upwindsecurity/terraform-google-onboarding/issues/12)) ([c03e6ef](https://github.com/upwindsecurity/terraform-google-onboarding/commit/c03e6efa15edc998fb7a489cc0c90232d78084e1))

## [2.4.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.3.0...v2.4.0) (2025-06-17)

### Features

* **AG-2923:** reduce storageAdmin role to only required permissions ([#9](https://github.com/upwindsecurity/terraform-google-onboarding/issues/9)) ([e16bc75](https://github.com/upwindsecurity/terraform-google-onboarding/commit/e16bc7538af8881ddee8b4d124c11fba06a9b02d))


## [2.3.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.2.0...v2.3.0) (2025-06-17)

### Features

* **AG2922:** remove token creator bindings, allow cloudscanner to impersonate scaler ([#8](https://github.com/upwindsecurity/terraform-google-onboarding/issues/8)) ([9ac7555](https://github.com/upwindsecurity/terraform-google-onboarding/commit/9ac7555b90d3f19c7c9f5e85ce6422396db9d1ef))

## [2.2.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.1.0...v2.2.0) (2025-06-17)

### Features

* **AG-2921:** add variable to control WIF project ([#6](https://github.com/upwindsecurity/terraform-google-onboarding/issues/6)) ([d1e65c0](https://github.com/upwindsecurity/terraform-google-onboarding/commit/d1e65c0d3430acde20c42f89a7468a59a70a989e))
## [2.1.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.0.0...v2.1.0) (2025-06-16)

### Features

* update release workflow and CI/CD pipeline ([#3](https://github.com/upwindsecurity/terraform-google-onboarding/issues/3)) ([870d989](https://github.com/upwindsecurity/terraform-google-onboarding/commit/870d98904360cb9b6111b55a8d037081a288f4c8))

### Bug Fixes

* clean up whitespace and formatting in workflow and documentation files ([#4](https://github.com/upwindsecurity/terraform-google-onboarding/issues/4)) ([fcaedcd](https://github.com/upwindsecurity/terraform-google-onboarding/commit/fcaedcddda35d8a8f0a5bbf7f66ebb0cbfef02e4))

## [2.0.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v1.0.0...v2.0.0) (2025-06-16)

### ⚠ BREAKING CHANGES

* **AG-2890:** this upgrades the Upwind GCP deployments
    to use Workload Identity Federation instead of directly
    using Service Accounts by creating a private key.

    An identity pool is created and trust is configured with the
    Upwind AWS account. It will be necessary for a customer to
    provide a credential configuration for WIF after creation
    using the gcloud command specified in the documentation, and
    uploading this to Upwind.

### Features

* **AG-2890:** GCP Workload Identity Federation ([#1](https://github.com/upwindsecurity/terraform-google-onboarding/issues/1)) ([629dee6](https://github.com/upwindsecurity/terraform-google-onboarding/commit/629dee6529ebd9945e6f034202a0a938b1a4da4f))

## [2.0.1](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v2.0.0...v2.0.1) (2025-06-16)

### Bug Fixes

* **AG-2911:** update changelog and manage tags ([23ba690](https://github.com/upwindsecurity/terraform-google-onboarding/commit/23ba690e942aeaacccd73395c66a4e65dd86e16f))

## [2.0.0](https://github.com/upwindsecurity/terraform-google-onboarding/compare/v1.0.0...v2.0.0) (2025-06-12)

### ⚠ BREAKING CHANGES

* **AG-2670:** Implements Workload Identity Federation for GCP organization onboarding, replacing prior Service Account key creation method.

### Features

* **AG-2670:** Implements Workload Identity Federation for GCP organization onboarding, replacing prior Service Account key creation method.

## 1.0.0 (2025-06-09)

Initial commit of onboarding modules.
