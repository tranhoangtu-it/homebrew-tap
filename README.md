# homebrew-tap

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=flat-square)](./LICENSE)
[![Homebrew Tap](https://img.shields.io/badge/Homebrew-Tap-FBB040?style=flat-square&logo=homebrew&logoColor=black)](https://brew.sh/)
[![Maintainer](https://img.shields.io/badge/Maintainer-tranhoangtu--it-181717?style=flat-square&logo=github)](https://github.com/tranhoangtu-it)

Personal [Homebrew](https://brew.sh/) tap for installing macOS and Linux formulae and casks published by [`tranhoangtu-it`](https://github.com/tranhoangtu-it).

## Architecture

```mermaid
flowchart LR
  User["macOS / Linux User"] -->|"brew tap"| Tap["tranhoangtu-it/homebrew-tap"]
  Tap -->|"Formula / Cask Resolution"| Spec["Formula/*.rb & Casks/*.rb"]
  Spec -->|"brew install & upgrade"| Releases["GitHub Release Tarballs / Source"]
```

## Quick Start

Tap the repository:

```bash
brew tap tranhoangtu-it/tap https://github.com/tranhoangtu-it/homebrew-tap
```

Install or upgrade a formula from this tap:

```bash
brew install tranhoangtu-it/tap/<formula>
brew upgrade tranhoangtu-it/tap/<formula>
```

## Untap

```bash
brew untap tranhoangtu-it/tap
```

## Repository Structure

```text
homebrew-tap/
├── LICENSE     # MIT license
└── README.md   # Tap installation and usage documentation
```

## License

Licensed under the [MIT License](./LICENSE).
