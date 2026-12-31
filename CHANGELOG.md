# Changelog

## [1.4.1](https://github.com/tmux-revamped/tmux-plugin-template/compare/v1.4.0...v1.4.1) (2026-12-31)

### Bug Fixes

* **cache:** claim the refresh lock atomically ([ab0688e](https://github.com/tmux-revamped/tmux-plugin-template/commit/ab0688e7c9ac759c39832ae63fe53ebc7b6cf4d8))

## [1.4.0](https://github.com/tmux-revamped/tmux-plugin-template/compare/v1.3.1...v1.4.0) (2026-12-29)

### Bug Fixes

* **ci:** keep node_modules out of coverage gate ([08becaf](https://github.com/tmux-revamped/tmux-plugin-template/commit/08becaf1c47113d9f04d9340fde0db4769d5c5d3))
* offer no file after a fish option's value ([d469027](https://github.com/tmux-revamped/tmux-plugin-template/commit/d469027c6c178d22e18d79786cfd180af4487126))

### Features

* let status placeholders draw short forms ([433f610](https://github.com/tmux-revamped/tmux-plugin-template/commit/433f610ce01c1dcbfcb6b90cd50ac0e499e8d5b5))
* pick status forms by client width ([d6414a7](https://github.com/tmux-revamped/tmux-plugin-template/commit/d6414a7fbc308a914d90fdda4ce0a05fb6f6dd6a))

## [1.3.1](https://github.com/tmux-revamped/tmux-plugin-template/compare/v1.3.0...v1.3.1) (2026-11-30)

### Bug Fixes

* meet the family's lint and test rules ([486250c](https://github.com/tmux-revamped/tmux-plugin-template/commit/486250ce92737a63939ba879ff4b9f05c9aff866))

## [1.3.0](https://github.com/tmux-revamped/tmux-plugin-template/compare/v1.2.3...v1.3.0) (2026-11-19)

### Bug Fixes

* fold a table wider than the terminal ([b3420bd](https://github.com/tmux-revamped/tmux-plugin-template/commit/b3420bdc95de868c469d10d088667ec6478419a4))
* read the grep of macOS as bsd in doctor ([4be14e2](https://github.com/tmux-revamped/tmux-plugin-template/commit/4be14e287df06a4e0ebbee32d8dfc192ce6e91d7))
* stop a recording that hangs ([8ba1edf](https://github.com/tmux-revamped/tmux-plugin-template/commit/8ba1edfbbc6b1000f8ce7e46537574b7b24f464d))

### Features

* add a settings row to the doctor library ([8bf672b](https://github.com/tmux-revamped/tmux-plugin-template/commit/8bf672bfc923cee8654906744dafff7d51150b36))

## [1.2.3](https://github.com/tmux-revamped/tmux-plugin-template/compare/v1.2.2...v1.2.3) (2026-11-18)

### Bug Fixes

* stop counting some characters twice ([5a0da7e](https://github.com/tmux-revamped/tmux-plugin-template/commit/5a0da7eb2345946e59a14a0b78c1e9c9c4f53dd0))

## [1.2.2](https://github.com/tmux-revamped/tmux-plugin-template/compare/v1.2.1...v1.2.2) (2026-11-16)

### Bug Fixes

* **screens:** start new panes in the demo shell ([492dfbb](https://github.com/tmux-revamped/tmux-plugin-template/commit/492dfbbe6fcbd644082c9c82e6ffb3a23886f1e8))

## [1.2.1](https://github.com/tmux-revamped/tmux-plugin-template/compare/v1.2.0...v1.2.1) (2026-11-16)

### Bug Fixes

* **new-member:** keep the .PHONY line ([457248d](https://github.com/tmux-revamped/tmux-plugin-template/commit/457248d5b2bfbce6ef0c25f432d938f667286d12))

## [1.2.0](https://github.com/tmux-revamped/tmux-plugin-template/compare/v1.1.0...v1.2.0) (2026-11-16)

### Features

* add the man page, completions and install ([766e5bf](https://github.com/tmux-revamped/tmux-plugin-template/commit/766e5bf373aba6a925f9d5a94ae2a6d172a24350))
* add the template-revamped command ([a1bc92b](https://github.com/tmux-revamped/tmux-plugin-template/commit/a1bc92b0654e42630566f2f0a3f0c88c7eeaaafc))
* record every screen inside a real tmux ([0fa4701](https://github.com/tmux-revamped/tmux-plugin-template/commit/0fa4701ac66bd69ea5d0be6e769469d1d29cad5c))
* scaffold a new member with make new-member ([0680096](https://github.com/tmux-revamped/tmux-plugin-template/commit/0680096c787adf1ebb039538fd1cacf9f270560b))

## [1.1.0](https://github.com/tmux-revamped/tmux-plugin-template/compare/v1.0.0...v1.1.0) (2026-11-16)

### Bug Fixes

* **ci:** read the first released version, not Unreleased ([0d27735](https://github.com/tmux-revamped/tmux-plugin-template/commit/0d27735683c884df3cfa5151f5f4dc303b48d017))
* **family:** fail when git cannot read a mode ([f040d49](https://github.com/tmux-revamped/tmux-plugin-template/commit/f040d494c193e230d36090b2a8a2cebd6ceac808))
* **family:** honor only active exceptions ([0e3e4e7](https://github.com/tmux-revamped/tmux-plugin-template/commit/0e3e4e7662b6f0e6c1d21b7c894c2cb04fff00a3))
* **family:** read html taglines in gen-readme ([74fe0c6](https://github.com/tmux-revamped/tmux-plugin-template/commit/74fe0c6af47d4a2831fe12cdc1099406922cff66))
* **family:** reject unquoted replacements ([0e2db9b](https://github.com/tmux-revamped/tmux-plugin-template/commit/0e2db9b1677aca26030326fb005e6a8a28932990))
* **family:** require executable entry points ([c526cae](https://github.com/tmux-revamped/tmux-plugin-template/commit/c526cae2914fa25fdf32c43cd1200762378b773a))
* **family:** stage only the owned files on propagate ([be0c2a5](https://github.com/tmux-revamped/tmux-plugin-template/commit/be0c2a57d7fd40393ef27f562b5eaf04979917c4))
* make the suite portable across the runners ([0312588](https://github.com/tmux-revamped/tmux-plugin-template/commit/031258807b239d8f6d53d151d8d01ab20e7ce1ca))
* quote the coverage path and share one Makefile ([a7d0dfa](https://github.com/tmux-revamped/tmux-plugin-template/commit/a7d0dfaff4ae58e3b03c61b031b9c6a4fcfb63cc))
* **test:** start the test server without tmux.conf ([62d5159](https://github.com/tmux-revamped/tmux-plugin-template/commit/62d515946a9a38ca966270c2f8b263db69f053ee))

### Features

* add a shared desktop notifier ([72011c2](https://github.com/tmux-revamped/tmux-plugin-template/commit/72011c2884aa2e35dd32b94f6ffdb7ea0ed8aa81))
* **family:** accept bot updates in the audit ([c1d415e](https://github.com/tmux-revamped/tmux-plugin-template/commit/c1d415ec37fbe4c19df41cc0a511d4f46c87310a))
* **family:** add the family contract and tooling ([ed4de46](https://github.com/tmux-revamped/tmux-plugin-template/commit/ed4de46114494f1565fa9514ed3502b77e3a4012))
* **family:** measure key clashes against a live server ([d37236e](https://github.com/tmux-revamped/tmux-plugin-template/commit/d37236edb8a9c9f9d5f5bd60d24fb10f32cf80ee))
* **family:** one shared core and one pipeline ([84a64c7](https://github.com/tmux-revamped/tmux-plugin-template/commit/84a64c775718e1dc6025909e4228a59b9925f3d8))

## [1.0.0] - 2026-06-19

### Added

* Async, temp-file-free value cache backed by tmux server user-options. The hot
  path reads a cached option and returns instantly; a detached worker recomputes
  stale values in the background, so the status render never blocks.
* Stampede-guarded background refresh with a dead-worker timeout.
* Platform detection with memoized `uname` and macOS, Linux, and BSD predicates.
* tmux option get, set, and unset helpers.
* Opt-in structured logging under `~/.tmux`, off by default.
* Command availability probe.
* bats test harness with an in-memory tmux mock for unit tests and a real-socket
  harness for integration tests.
* Makefile targets for `test`, `test-unit`, `coverage`, and `lint`.
* CI matrix across Ubuntu and macOS, a shellcheck lint job, and a kcov coverage
  job that enforces a 95% line-coverage floor.
