# Changelog

## [1.1.0](https://github.com/bennythejudge/asdf-plugin-okta-aws-cli/compare/v1.0.2...v1.1.0) (2026-12-24)


### Features

* verify release SHA-256 checksums on download ([#58](https://github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/58)) ([876e2e1](https://github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/876e2e1dbfbfdaac8c2933996360d2f763b295eb))

## [1.0.2](https://github.com/bennythejudge/asdf-plugin-okta-aws-cli/compare/v1.0.1...v1.0.2) (2026-06-26)


### Bug Fixes

* **asdf-okta-aws-cli:** Fix install ([#15](https://github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/15)) ([0725960](https://github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/072596035a5a544dd4b55c2b0e321b0853bcc3d2))
* older versions break CI ([#24](https://github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/24)) ([a304150](https://github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/a304150cb5c7775b278122a59121f1bb5c21b8ef))

### [1.0.1](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/compare/v1.0.0...v1.0.1) (2025-03-24)


### Bug Fixes

* Ensure the right ARCH is used for versions > 0.2.1 ([#6](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/6)) ([98e6865](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/98e68659331c07b96f6983ff2a4dc6ffb4d35927))

## 1.0.0 (2023-04-18)


### Features

* create asdf GitHub template ([37969b1](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/37969b197bba95f2e7a6c7f84bd57fb24c7af9d9))
* implement latest-stable from GH releases with fallback ([#61](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/61)) ([2f9694e](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/2f9694e5753dd76accde9afdc3fdfb37fb20e22f))
* release workflow with release-please ([03a69e5](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/03a69e58a8f3cfd8481deb08d094c5efc55316d9))
* support generating gitlab hosted plugins ([#24](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/24)) ([2e64f8d](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/2e64f8df0c007e0eeae0876312643963e3957f2a))
* use vars instead of keyword expansion in code ([2b81667](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/2b81667111e890ca1d8e59b221c38b0cacbdcc82))


### Bug Fixes

* add copyright to template repo ([#39](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/39)) ([d3c789c](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/d3c789c0e6dad4fae401c98d885bb9781a42788d))
* add missing placeholder ([e9b2f8c](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/e9b2f8c88dbec4730d0ad0ed49ebc50b49be2184))
* add missing replacement instruction ([4ee7a89](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/4ee7a89596b81a4b34ae01097da3409454055dd2))
* asdf-direnv compat with bash_source for utils include ([a20d908](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/a20d908d93f7810d7ab664c0fcffd9b6b4c07637))
* bump versions of shfmt and shellcheck ([9f1a1a8](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/9f1a1a8db9ddbda1f39f933bd0e802c665f5ab5f))
* CI issue with git rev-parse ([#33](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/33)) ([4dbe61a](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/4dbe61aa8c829ead34d9dcec78f257ceb54d2478))
* compute install path correctly in install func ([#42](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/42)) ([8c5f428](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/8c5f4281c54bc9555a2cfdde069dd132d8607de3))
* cut usage in exec exists check ([368d30a](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/368d30ae14d9782f4bb6a57cac7f7f1cd3e61965))
* delete Why section from toc ([#51](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/51)) ([312d3a6](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/312d3a6bd6877d24320db03d5e1b03dd689b847e))
* future-proof `git read-tree --prefix` call ([#54](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/54)) ([2da19ff](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/2da19ff1d11af309e6d05b44550b8f776de4de61))
* github ci build workflow ([f6a78e1](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/f6a78e1a9ea21f05e7b9965525555be43faab442))
* github workflow badges ([#35](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/35)) ([d5cc66a](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/d5cc66a024f1cb9a709ead78d28d11f8ec8e43e3))
* github workflow badges ([#36](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/36)) ([b24787d](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/b24787de265ca797d54c55aa1d09c31dcd68c72f))
* halts GitHub Actions on this repo ([61e578a](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/61e578aa2a8d089e389a1f3a6735268f08f0a5dc))
* license todo item ([83ea8b5](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/83ea8b53cc4e51e7a23cae99b91b483331ef397a))
* plugin add command in README.md ([338bac9](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/338bac9bc170b495c34f9a62bbc69f0c3f932cae))
* pre-commit errors ([adc48e9](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/adc48e980307b19fab1c589094f20d7ef81c7cf9))
* release please workflow permissions ([#60](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/60)) ([a5f24b7](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/a5f24b707c016f0ac3eb03939dde5e8d8ebd746a))
* rename master to main ([#41](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/41)) ([c2315a0](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/c2315a0d2ddb7c6c2335dc06665ed32a9e4e369d))
* rm nodejs ([bcf2a7c](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/bcf2a7c05a20712b5ff5c1e4fb6db7a9520f28b1))
* typos ([#55](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/55)) ([62d1095](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/62d1095fe929ef6808d171092c05f95628f0edd4))
* use tool repo URL as default value for homepage ([#50](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/issues/50)) ([9ce451f](https://www.github.com/bennythejudge/asdf-plugin-okta-aws-cli/commit/9ce451f3da5642692ea7d62ca9fff0f940d06c75))
