<p align="center">
  <img src="logo.png" alt="H Ecosystem Homebrew Tap" width="112" />
</p>

<h1 align="center">hlangdev/homebrew-hlang</h1>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache_2.0-blue.svg" alt="License: Apache-2.0" /></a>
</p>

Official Homebrew tap for the [H programming language](https://h-lang.dev) ecosystem on Linux and macOS.

## Usage

Tap the repository and list available formulas:

```bash
brew tap hlangdev/hlang
brew search hlangdev/hlang
```

Install any formula from the tap (run `brew trust hlangdev/hlang` first on Homebrew versions that enforce tap trust):

```bash
brew trust hlangdev/hlang
brew install hlangdev/hlang/<formula>
```

For example:

```bash
brew install hlangdev/hlang/h-lang
brew install hlangdev/hlang/hv-lang
```

To build a formula from its `main` branch instead of a tagged release:

```bash
brew install --HEAD hlangdev/hlang/<formula>
```

## Formulas & History

- Browse all available formulas in [Formula/](Formula/).
- See [CHANGELOG.md](CHANGELOG.md) for formula additions, version bumps, and tap updates.

## Desktop & Platform Notes

- Formulas target Linux (`x86_64`) and macOS (`arm64` / `x86_64`); see each individual file in [Formula/](Formula/) for per-formula platform support and dependencies.
- GUI formulas automatically register `.desktop` launchers and icons under `${XDG_DATA_HOME:-$HOME/.local/share}` on Linux and `.app` bundles linked into `~/Applications` on macOS during `post_install`.
- Building `h-lang` from source bootstraps via Homebrew's `llvm` and `gcc` formulas.
