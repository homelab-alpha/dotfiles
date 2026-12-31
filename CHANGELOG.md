# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Add a brand guide and branding files in `.github/branding/` (logo, icons,
  favicon, and social preview), and show the logo at the top of `README.md`
- Add the `badges.yml` workflow and `.github/scripts/generate_badges.py` to render the
  README badges, including Super Linter and CodeQL, as SVG files on the `badges`
  branch
- feat(github): add accessibility checks [f350d18](https://github.com/homelab-alpha/dotfiles/commit/f350d1824307097ae0f21503eb86439d0381796d) by [@homelab-alpha](https://github.com/homelab-alpha)
- feat(scripts): support NO_COLOR [603e17c](https://github.com/homelab-alpha/dotfiles/commit/603e17c5ffcdd887fcb82638a83e9f11ef2e3080) by [@homelab-alpha](https://github.com/homelab-alpha)
- feat(ci): add yearly copyright year update [16fc7b8](https://github.com/homelab-alpha/dotfiles/commit/16fc7b8639f37d093073b1b4177e94a92d74897c) by [@homelab-alpha](https://github.com/homelab-alpha)
- feat(release): add hotfix, coldfix and breaking [74d3c9e](https://github.com/homelab-alpha/dotfiles/commit/74d3c9eaef7fe64d7f91f858ad1f297aa5047371) by [@homelab-alpha](https://github.com/homelab-alpha)
- feat(release): post the announcement as a form [605a6cd](https://github.com/homelab-alpha/dotfiles/commit/605a6cd455235aa12dea01807681e8175c6b126e) by [@homelab-alpha](https://github.com/homelab-alpha)

### Changed

- Move the repository tooling (`lint.sh`, `generate_badges.py`, `setup_gpg.sh`,
  and `verify_signatures.sh`) from `scripts/` to `.github/scripts/`, the
  branding from `assets/branding/` to `.github/branding/`, and the code style
  guide from `docs/` to `.github/docs/`
- Add a 20 px protective border to the logo SVGs and show the logo in
  `README.md` at a fixed height of 100 px
- Update the badges only after Lint Repository and CodeQL ran and passed for the
  same commit: remove the `push` trigger from `badges.yml` and add the
  `check-workflows` job
- Replace the `img.shields.io` badges in `README.md` with the self-hosted
  badges
- Explain in `.github/super_linter.env` when to enable PowerShell validation
- Explain in `codeql.yml` when to add a language
- Ignore `notes.md`, `super_linter.log`, and Python cache files in `.gitignore`
- Replace the deprecated `deny-licenses` option in `dependency_review.yml` with
  an `allow-licenses` list of permissive licenses and CC BY-NC-SA 4.0, so GPL
  and LGPL stay blocked
- Check development dependencies too in `dependency_review.yml`, by setting
  `fail-on-scopes` to `runtime, development`
- chore: adopt the shared template as the repository standard [5f21718](https://github.com/homelab-alpha/dotfiles/commit/5f217183293287b7ea0b4bea07fb9280a6be2d4a) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(deps): comment on the pull request only when the dependency review fails [fa150fe](https://github.com/homelab-alpha/dotfiles/commit/fa150fec541d7a55ef5aa044c8595f50dad48ceb) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: add CLAUDE.md with the project rules for Claude Code [5ded797](https://github.com/homelab-alpha/dotfiles/commit/5ded7970fae72b8cac8a7eabc8f89583f6f2896d) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(repo): adopt the current repository standard [5cc4f90](https://github.com/homelab-alpha/dotfiles/commit/5cc4f90057429997a303ad53ac45e77a4e4fb8bf) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(repo): sync the latest shared updates [96d50dc](https://github.com/homelab-alpha/dotfiles/commit/96d50dce232f64357fa5e4edf334a710eb30f1d1) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(workflows): replace deny-licenses with allow-licenses [0e0e9ad](https://github.com/homelab-alpha/dotfiles/commit/0e0e9ad5139c9cebadc9c6254fbcd5665196bba2) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(repo): sync with the shared standard [d063d7c](https://github.com/homelab-alpha/dotfiles/commit/d063d7c2a9811ba203d08408d69422d34eec2268) by [@homelab-alpha](https://github.com/homelab-alpha)
- ci(workflows): request a reviewer on bot PRs [00bc580](https://github.com/homelab-alpha/dotfiles/commit/00bc58047b1ef4d4e2419b71ab2bc05709dcd61e) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(github): sync Hugo and Dart Sass rules [db0c65b](https://github.com/homelab-alpha/dotfiles/commit/db0c65b144395f9581e6909aed027e4612157082) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(github): sync runners, Renovate, and linters [12cb7c6](https://github.com/homelab-alpha/dotfiles/commit/12cb7c6a2d2463fc21f43f71faebd176793c3691) by [@homelab-alpha](https://github.com/homelab-alpha)
- ci(workflows): run workflows for bots [f2d8543](https://github.com/homelab-alpha/dotfiles/commit/f2d8543607d72946ff5307ada992b03925d17327) by [@homelab-alpha](https://github.com/homelab-alpha)
- ci(workflows): allow BlueOak-1.0.0 license [a6b55f1](https://github.com/homelab-alpha/dotfiles/commit/a6b55f1248866c9cf3e2a1e773d4cbe16c9f76d8) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(labels): add dependency update labels [041ee8f](https://github.com/homelab-alpha/dotfiles/commit/041ee8fda8bb01c8d039e774c5ba036c48c996e5) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(renovate): remove default assignees [19298e1](https://github.com/homelab-alpha/dotfiles/commit/19298e11f3d2e6b1ec726ce2c360734629e524cc) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(renovate): group and automerge updates [80a751d](https://github.com/homelab-alpha/dotfiles/commit/80a751dd0241a88f57b46c990fec5123e7fd7723) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(sync): sync shared files [ec626d3](https://github.com/homelab-alpha/dotfiles/commit/ec626d3fef33b4faf179362bd2510730f370950a) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: move and update AI contribution policy [d92c35e](https://github.com/homelab-alpha/dotfiles/commit/d92c35e10f0b34821d83546f845d3476f2d59c8f) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore: sync files with the shared standard [052e7a1](https://github.com/homelab-alpha/dotfiles/commit/052e7a1906ddb5467b6c59371cb09c7b6bf2e818) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(workflows): allow the PSF-2.0 license [8b89434](https://github.com/homelab-alpha/dotfiles/commit/8b89434f65802b11dd39cb63a934c63319bfb459) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(workflows): allow more MIT-like licenses [c9f4640](https://github.com/homelab-alpha/dotfiles/commit/c9f46403f29557baf95d223a7d6ca82e12cfc512) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(renovate): group npm updates in one pr [838f24c](https://github.com/homelab-alpha/dotfiles/commit/838f24cf80fd17bbf356ee47cf22a25808eb7c8e) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(renovate): group docker compose images [b2d852e](https://github.com/homelab-alpha/dotfiles/commit/b2d852e3cd4039cd4360c77b1520f788309bd2ec) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(labels): add renovate dependency labels [017bc99](https://github.com/homelab-alpha/dotfiles/commit/017bc9915740e59fabdf2158a6c8605ced282a0e) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: add conventional commits cheatsheet [4154bbc](https://github.com/homelab-alpha/dotfiles/commit/4154bbc32dc20fc36382692a8d9aeb24bee9548c) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs(readme): add values to badge alt text [7622d65](https://github.com/homelab-alpha/dotfiles/commit/7622d65914452083233a84157e8feed82962bb9f) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: add accessibility statement [7ec0fbe](https://github.com/homelab-alpha/dotfiles/commit/7ec0fbefcfa08318987412cf282a4b6141990dec) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: link the accessibility statement [8487937](https://github.com/homelab-alpha/dotfiles/commit/8487937d3c7fc1b6a025b31c28dff8afffdffdf5) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: document NO_COLOR support [84e13ed](https://github.com/homelab-alpha/dotfiles/commit/84e13ed23801a64d4031b7852d3fc1718275c876) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: update the accessibility statement [68ccfc0](https://github.com/homelab-alpha/dotfiles/commit/68ccfc09be08ab2c764221dbfd2cfc2cc11fb068) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(renovate): ignore bot and owner commits [19b7d68](https://github.com/homelab-alpha/dotfiles/commit/19b7d6857d8d91977063d066487675b9c2c9267a) by [@homelab-alpha](https://github.com/homelab-alpha)
- ci(release): tag version commit, fix mentions [d9ba6f5](https://github.com/homelab-alpha/dotfiles/commit/d9ba6f5b42d2bf3f8ba1590e428d36fed751b5fe) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs(policy): fix timeout-minutes indentation [c1914ed](https://github.com/homelab-alpha/dotfiles/commit/c1914ed9daa4ba577f9f21682193dbe011fb2ba7) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: record the Kairos card checks [1785d02](https://github.com/homelab-alpha/dotfiles/commit/1785d02038912166c3c0b717ac4439dc18dc61b7) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: fix spelling and grammar [2a8c6a5](https://github.com/homelab-alpha/dotfiles/commit/2a8c6a58821dab30b2ead7fa206a6fa98413ef54) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: improve code comments [7a93886](https://github.com/homelab-alpha/dotfiles/commit/7a9388619a1ced62301eb3839ed37053c7900ac2) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore: sync code comments [c8f89e5](https://github.com/homelab-alpha/dotfiles/commit/c8f89e59039798040f9d38225a4f2644762dc31c) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(workflow): sync release and changelog [ea62372](https://github.com/homelab-alpha/dotfiles/commit/ea6237221d3510a6ada8562c2856e80f3b7db55e) by [@homelab-alpha](https://github.com/homelab-alpha)
- build(node): move dev tooling to Node.js 26 LTS [e65c9a3](https://github.com/homelab-alpha/dotfiles/commit/e65c9a3567c695062aa51f062d5730ea41d29afd) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: sync documentation with the code [bcb51fa](https://github.com/homelab-alpha/dotfiles/commit/bcb51fa1e7312f7b43d969655ec3dc62139ca95e) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: correct outdated documentation [316e5ba](https://github.com/homelab-alpha/dotfiles/commit/316e5ba7826b481a74bfd6e9eafb9231ad9373f1) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: correct the remaining references [60993c5](https://github.com/homelab-alpha/dotfiles/commit/60993c5f31f110db578af3b348a5e08cd28283c2) by [@homelab-alpha](https://github.com/homelab-alpha)

### Deprecated

### Removed

### Fixed

- Fix the link to the documentation site in `README.md`, which pointed to
  `homelab-alpha.nl/docs/dotfiles/` instead of `homelab-alpha.nl/dotfiles/`
- Fix the GitHub link in `NOTICE`, which pointed to `github.com/dotfiles`
  instead of `github.com/homelab-alpha`
- Fix the table of contents link of `CONTRIBUTING.md` to its first heading
- fix(renovate): fix invalid automergeType and vulnerability rule [680f92d](https://github.com/homelab-alpha/dotfiles/commit/680f92d02dfe687241a7ddc66854a26e3bb6b9a4) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(bash-script): sync install scripts with the shell-script repository [84456bb](https://github.com/homelab-alpha/dotfiles/commit/84456bb1dbf89d0e05ad0268bd618485a5d23739) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(labels): skip unchanged labels and retry failed writes [6e34546](https://github.com/homelab-alpha/dotfiles/commit/6e3454666e58c23fc84d4a294bbf7623e646fe41) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(docs): fix the TOC link to the first heading [6203c32](https://github.com/homelab-alpha/dotfiles/commit/6203c329b5ff179f6570ece6b2219a5c77e853e1) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(docs): fix the documentation site link [99001f7](https://github.com/homelab-alpha/dotfiles/commit/99001f7ce6771c19cf766418709af692561b2bd2) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(changelog): remove the date from Unreleased [8852779](https://github.com/homelab-alpha/dotfiles/commit/8852779582e3e80f062aa43ec0e648235d520c1b) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(changelog): remove the Unreleased link [642689e](https://github.com/homelab-alpha/dotfiles/commit/642689eed21c5382e8fbfac01e7c42241f3e8737) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(workflow): do not draft Renovate PRs [eed3611](https://github.com/homelab-alpha/dotfiles/commit/eed3611422970877e283116fbf47a5b5d233ec71) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(renovate): remove invalid security rule that disabled grouping [d1e4ad7](https://github.com/homelab-alpha/dotfiles/commit/d1e4ad7caa94f671d9a140e38b14980e894e9018) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(renovate): label all updates in a group [c9d2744](https://github.com/homelab-alpha/dotfiles/commit/c9d27440e640014db7b1a16d9b2a0592c23a7080) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(scripts): sync two scripts with shell-script [2e42809](https://github.com/homelab-alpha/dotfiles/commit/2e428095d7a6c8ca59b257763a7f5506f961d09f) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix: correct dotfiles bugs [f83dcf4](https://github.com/homelab-alpha/dotfiles/commit/f83dcf41e6e0c8916259c13c35d1df0f7e6d0d0f) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(nano): repair and update the syntax files [b043fca](https://github.com/homelab-alpha/dotfiles/commit/b043fca7aa981b55601ed3cea3ef49defca7438f) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(renovate): prevent broken npm lockfiles [71897c2](https://github.com/homelab-alpha/dotfiles/commit/71897c2c5098ae7ec62cf9773b112d2b7e8ff60d) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(installer): protect backups and report errors [df9e184](https://github.com/homelab-alpha/dotfiles/commit/df9e184ea167283184cb724c99c0ed9ec1dfe588) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(workflows): keep PRs open, check dev branches [7ef0460](https://github.com/homelab-alpha/dotfiles/commit/7ef04602cc162462e677caff2bb238108dd89317) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(workflows): repair workflows and docs [bf556e7](https://github.com/homelab-alpha/dotfiles/commit/bf556e79462f77b6369e77c45ca9158ae543fbc7) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(aliases): repair three aliases [16b230a](https://github.com/homelab-alpha/dotfiles/commit/16b230a20a32fcbe2839c7165fa14361c840e702) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(workflows): support pull requests from forks [eb1e0ca](https://github.com/homelab-alpha/dotfiles/commit/eb1e0cae5c196d68424b4fd7f4bfad3b965e998f) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(gpg): store the key in the chosen directory [faf0253](https://github.com/homelab-alpha/dotfiles/commit/faf02533ca42ed1ee83234f0c5836ae78f2ed4f3) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(deps): update js-yaml and Renovate config [1f5822c](https://github.com/homelab-alpha/dotfiles/commit/1f5822c08f17f322065914461759307828ba8856) by [@homelab-alpha](https://github.com/homelab-alpha)

### Security

- Override the transitive dev dependencies `glob` (14.0.3) and `minimatch`
  (11.0.3) to fix Dependabot alerts, which textlint pulls in
- fix(security): verify downloads and hide keys [081e90c](https://github.com/homelab-alpha/dotfiles/commit/081e90c7cec59c1e5e6de30d2e5ad9d43392bfdf) by [@homelab-alpha](https://github.com/homelab-alpha)
