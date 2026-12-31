# Changelog

All notable changes to `homebrew-hlang` are documented in this rolling changelog.

### Added
- Added `Formula/hv-lang.rb` (`v0.0.1`, `Apache-2.0`) installing `hvc` and `share/hv-lang` on Linux and macOS, verifying `hvc --version`, `hvc check`, `hvc build --attest`, and `hvc inspect-bc`.
- Added `Formula/shunt.rb` (`v0.1.0`, `MIT`) staging `hllibs v0.5.0`, installing `shunt` and `shunt-cli`, and verifying fixture generation/verification plus headless PPM rendering.
- Added `Formula/doom-h.rb` (`--HEAD`, Linux and macOS) staging `hllibs` `main`, registering desktop launchers on Linux, building `doom-h.app` on macOS, and verifying with `doom-h --demo --no-audio --headless-dump`.
- Added `Formula/hbench.rb` (`--HEAD`, Linux and macOS) staging `hllibs v0.4.2`, building `hlbench` and `hlbench-gui`, installing `benchmarks/` into `pkgshare`, registering `hlbench-gui.desktop` / `hlbench-gui.app`, and verifying CLI + headless rendering.
- Added `ruby -c Formula/*.rb` syntax verification and expanded `brew audit --formula` coverage in `.github/workflows/ci.yml`.
- Documented all tap formulas (`h-lang`, `shade`, `cinderboot`, `doom-h`, `hbench`) and automatic desktop/application launcher registration in `README.md`.
- Added `post_install` desktop and icon registration into `$XDG_DATA_HOME` / `~/.local/share` (with `opoo` fallback on non-writable `HOME`) for `Formula/shade.rb` and `Formula/cinderboot.rb`.
- Added `Formula/shade.rb` for installing the Shade terminal emulator on Linux (`PolyForm-Noncommercial-1.0.0`), staging `hllibs v0.4.2` offline and verifying with `shade --smoke-test`.
- Added macOS (`macos-15`) support to `Formula/h-lang.rb` and `.github/workflows/ci.yml` alongside Linux CI coverage for `h-lang` and `shade`.
- Initial `Formula/h-lang.rb` formula for H (`v0.3.2`) building from the C bootstrap seed via `scripts/bootstrap.sh` and installing to Homebrew's prefix via `scripts/install.sh`.
- GitHub Actions workflow (`.github/workflows/ci.yml`) to verify `brew install --build-from-source` and `brew test` on Linux.

### Removed
- Moved `Formula/shunt.rb` (`buntatoes/shunt`) to the standalone personal tap `buntatoes/homebrew-tap` (`buntatoes/tap`).

### Changed
- Updated `Formula/h-lang.rb` to `v0.5.6` (squashed tarball SHA-256).
- Updated `Formula/hbench.rb` to `v0.6.0` (staging `hllibs v0.5.8` and linking `https://langbench.org`).
- Updated `Formula/hv-lang.rb` to `v0.1.2`.
- Updated `Formula/h-lang.rb` to `v0.5.4`.
- Updated `Formula/shunt.rb` to `v0.1.1` (`LicenseRef-MITNC-1.1` via `:cannot_represent`, staging `hllibs v0.5.5`).
- Updated `Formula/shade.rb` to `v0.1.4` and updated `shade` URLs to `https://github.com/hlangdev/shade`.
- Updated `Formula/h-lang.rb` to `v0.5.3`, `Formula/hv-lang.rb` to `v0.0.4`, `Formula/hbench.rb` to `v0.5.0`, and `Formula/shade.rb` to `v0.1.3`.
- Renamed `Formula/doom-h.rb` to `Formula/redoubt.rb` (`BSD-3-Clause`, `https://github.com/hlangdev/redoubt`, `io.github.hlangdev.redoubt`) and updated `.github/workflows/ci.yml`.
- Migrated tap references from `buntatoes/tap` (`buntatoes/homebrew-tap`) to `hlangdev/hlang` (`hlangdev/homebrew-hlang`) across all formulas, `.github/workflows/ci.yml`, and `README.md`, moving `h-lang`, `hbench`, and `hllibs` URLs to `github.com/hlangdev/...` (and `doom-h` now points to `github.com/hlangdev/doom-h`) while keeping `shade` and `cinderboot` pointed at `github.com/buntatoes/...`.
- Updated `Formula/h-lang.rb` from `v0.4.2` to `v0.5.0`.
- Updated `Formula/hbench.rb` to tagged release `v0.3.0` with `hllibs v0.5.0` and `io.github.hlangdev.hbench` macOS bundle metadata.
- Updated `Formula/shade.rb` (`hllibs v0.4.2`) and `Formula/doom-h.rb` (pinned `hllibs v0.5.0`, `io.github.hlangdev.doom-h` bundle identifier) to pull `hllibs` from `hlangdev/hllibs` and depend on `hlangdev/hlang/h-lang`.
- Updated `Formula/shade.rb` to `v0.1.2` (`BSD-3-Clause` license and updated checksum).
- Updated `Formula/shade.rb` to `v0.1.1`.
- Updated `Formula/h-lang.rb` from `v0.3.2` to `v0.4.2` and removed the Linux-only restriction so H installs on both macOS and Linux via Homebrew.
