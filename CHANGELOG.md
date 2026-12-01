# Changelog

## [0.6.1](https://github.com/coreplanelabs/terraform-provider-polylane/compare/v0.6.0...v0.6.1) (2026-12-01)


### Bug Fixes

* **gcp:** call the current connection routes and name blocking parts ([#43](https://github.com/coreplanelabs/terraform-provider-polylane/issues/43)) ([59ff524](https://github.com/coreplanelabs/terraform-provider-polylane/commit/59ff5247044a933ccb9846e81f288699dec1dc71))
* **gcp:** grant the reader storage bucket listing and clear the security gate ([#41](https://github.com/coreplanelabs/terraform-provider-polylane/issues/41)) ([0dfe057](https://github.com/coreplanelabs/terraform-provider-polylane/commit/0dfe057630b7fe01d580d176847831c29a3f9b43))

## [0.6.0](https://github.com/coreplanelabs/terraform-provider-polylane/compare/v0.5.0...v0.6.0) (2026-10-28)


### Features

* **gcp:** give the reader configuration access and drop beta names ([#38](https://github.com/coreplanelabs/terraform-provider-polylane/issues/38)) ([b1c5738](https://github.com/coreplanelabs/terraform-provider-polylane/commit/b1c573811437eeabdcf1f1eb74c6636ff7d5bc90))


### Bug Fixes

* **build:** use Go 1.27.3 to reject compromised emSign keys ([#35](https://github.com/coreplanelabs/terraform-provider-polylane/issues/35)) ([34a65a7](https://github.com/coreplanelabs/terraform-provider-polylane/commit/34a65a72ce75b05cf4773c7c3f54ae7b259cbaea))
* **gcp:** keep event delivery retries alive through connection activation ([#37](https://github.com/coreplanelabs/terraform-provider-polylane/issues/37)) ([a250b24](https://github.com/coreplanelabs/terraform-provider-polylane/commit/a250b245e84c7393376eff5fb8a73020ae1b448d))

## [0.5.0](https://github.com/coreplanelabs/terraform-provider-polylane/compare/v0.4.0...v0.5.0) (2026-10-14)


### Features

* **gcp:** grant reader project role-definition access ([#33](https://github.com/coreplanelabs/terraform-provider-polylane/issues/33)) ([3ceba2e](https://github.com/coreplanelabs/terraform-provider-polylane/commit/3ceba2e2f72067e4f0bdfa200c9d0bc940b4c9c9))

## [0.4.0](https://github.com/coreplanelabs/terraform-provider-polylane/compare/v0.3.0...v0.4.0) (2026-10-14)


### Features

* **gcp:** grant the connection reader Cloud Trace access ([#30](https://github.com/coreplanelabs/terraform-provider-polylane/issues/30)) ([9c16e0e](https://github.com/coreplanelabs/terraform-provider-polylane/commit/9c16e0e4cd635d9cb4a99f1fd7897e15e368c583))

## [0.3.0](https://github.com/coreplanelabs/terraform-provider-polylane/compare/v0.2.1...v0.3.0) (2026-10-13)


### Features

* **gcp:** grant GKE reads and optional workload operations ([#27](https://github.com/coreplanelabs/terraform-provider-polylane/issues/27)) ([f5090df](https://github.com/coreplanelabs/terraform-provider-polylane/commit/f5090df5ee063ab8a03ce3c73f4131c5c7210087))


### Bug Fixes

* **ci:** name the exact release in the create-github-app-token pin comment ([#29](https://github.com/coreplanelabs/terraform-provider-polylane/issues/29)) ([42e7a88](https://github.com/coreplanelabs/terraform-provider-polylane/commit/42e7a883f8cdadd1e954661812c0d9bd08a29cff))

## [0.2.1](https://github.com/coreplanelabs/terraform-provider-polylane/compare/v0.2.0...v0.2.1) (2026-10-09)


### Bug Fixes

* **gcp:** select all asset types for resource feed ([#24](https://github.com/coreplanelabs/terraform-provider-polylane/issues/24)) ([0d1c76d](https://github.com/coreplanelabs/terraform-provider-polylane/commit/0d1c76d219fba0ab17380d0eac74641bdca7f70e))

## [0.2.0](https://github.com/coreplanelabs/terraform-provider-polylane/compare/v0.1.2...v0.2.0) (2026-10-09)


### Features

* **provider:** add beta GCP connection resources and module ([#20](https://github.com/coreplanelabs/terraform-provider-polylane/issues/20)) ([388335e](https://github.com/coreplanelabs/terraform-provider-polylane/commit/388335e1f412b4258a693701f7c9caeb60bfc7e4))


### Bug Fixes

* upgrade to Go 1.27.2 and patched HTTP dependencies ([#22](https://github.com/coreplanelabs/terraform-provider-polylane/issues/22)) ([4d6cec6](https://github.com/coreplanelabs/terraform-provider-polylane/commit/4d6cec6d33b9345e7573769176199d0e0eef501f))

## [0.1.2](https://github.com/coreplanelabs/terraform-provider-polylane/compare/v0.1.1...v0.1.2) (2026-09-28)


### Bug Fixes

* **docs:** improve Polylane Registry onboarding and navigation ([#18](https://github.com/coreplanelabs/terraform-provider-polylane/issues/18)) ([c6a472b](https://github.com/coreplanelabs/terraform-provider-polylane/commit/c6a472b267a7f9b6e6889c5dfabb4b6ae3709d48))

## [0.1.1](https://github.com/coreplanelabs/terraform-provider-polylane/compare/v0.1.0...v0.1.1) (2026-09-28)


### Bug Fixes

* **ci:** use CodeQL Go autobuild extraction ([#16](https://github.com/coreplanelabs/terraform-provider-polylane/issues/16)) ([8a0ef8a](https://github.com/coreplanelabs/terraform-provider-polylane/commit/8a0ef8a6cb2c216051e4786e4fc4e03f020ada93))

## 0.1.0 (2026-09-28)


### Features

* **client:** generate scoped Polylane API client ([#3](https://github.com/coreplanelabs/terraform-provider-polylane/issues/3)) ([5cd8cea](https://github.com/coreplanelabs/terraform-provider-polylane/commit/5cd8ceaf421a2a1753fa9cb32fd090295eb7659c))
* **provider:** connect customer-managed AWS accounts ([#7](https://github.com/coreplanelabs/terraform-provider-polylane/issues/7)) ([3ae675d](https://github.com/coreplanelabs/terraform-provider-polylane/commit/3ae675d100b66adc86e5b8bcc7ff8332f43e526a))
* **provider:** manage workspaces members and teams ([#4](https://github.com/coreplanelabs/terraform-provider-polylane/issues/4)) ([0322545](https://github.com/coreplanelabs/terraform-provider-polylane/commit/0322545c06aab85f5dafc048854e1caf69cf39d4))
* scaffold terraform provider skeleton with CI, hermit, and release tooling ([#1](https://github.com/coreplanelabs/terraform-provider-polylane/issues/1)) ([d884c83](https://github.com/coreplanelabs/terraform-provider-polylane/commit/d884c8364792c16046457ed4a2490dde6b81258e))


### Bug Fixes

* **ci:** run checks on automated release PRs ([#8](https://github.com/coreplanelabs/terraform-provider-polylane/issues/8)) ([0c09705](https://github.com/coreplanelabs/terraform-provider-polylane/commit/0c097055183a10509c93bcc8a70bd2f06c26d69e))
* **provider:** prepare secure public releases ([#14](https://github.com/coreplanelabs/terraform-provider-polylane/issues/14)) ([89f9fa6](https://github.com/coreplanelabs/terraform-provider-polylane/commit/89f9fa6869aad8d26841a59607944209322bb4f3))
* **provider:** support API-key resource deletion ([#10](https://github.com/coreplanelabs/terraform-provider-polylane/issues/10)) ([e3d7eac](https://github.com/coreplanelabs/terraform-provider-polylane/commit/e3d7eac1444ff3820a090f0c59fecc5968154aa2))
