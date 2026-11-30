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

## Available Formulae

| Formula | Version | Description | Install |
|---|---:|---|---|
| [`clawleak`](https://tranhoangtu-it.github.io/clawleak/) | `1.13.0` | Secret scanner, lossless JSON/JSONL redactor & Claude `PreToolUse` guard | `brew install tranhoangtu-it/tap/clawleak` |
| [`twokey`](https://tranhoangtu-it.github.io/twokey/) | `0.7.1` | Two-person approval proxy for destructive cloud API calls | `brew install tranhoangtu-it/tap/twokey` |
| [`kvguard`](https://tranhoangtu-it.github.io/kvguard/) | `0.3.2` | 1-token prompt/KV cache bust detector & auto-healing proxy | `brew install tranhoangtu-it/tap/kvguard` |

## Quick Start

Tap the repository:

```bash
brew tap tranhoangtu-it/tap https://github.com/tranhoangtu-it/homebrew-tap
```

Install or upgrade a formula from this tap:

```bash
brew install clawleak twokey kvguard
brew upgrade clawleak twokey kvguard
```

## Untap

```bash
brew untap tranhoangtu-it/tap
```

## Repository Structure

```text
homebrew-tap/
├── Formula/
│   ├── clawleak.rb
│   ├── kvguard.rb
│   └── twokey.rb
├── LICENSE     # MIT license
└── README.md   # Tap installation and usage documentation
```

## License

Licensed under the [MIT License](./LICENSE).
