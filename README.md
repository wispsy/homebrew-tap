# homebrew-tap

Homebrew formulas for wispsy applications, frameworks, tools, etc.

## Installation

Add the Wispsy tap to your Homebrew installation:

```bash
brew tap wispsy/tap
```

## Available Formulas

| Formula | Description | Installation |
|---|---|---|
| **[clownfish](Formula/clownfish.rb)** | Lightweight, zero-dependency modern terminal emulator | `brew install clownfish` |
| **[evok](Formula/evok.rb)** | Programmable Python package management and builds | `brew install evok` |
| **[evok-build](Formula/evok-build.rb)** | Programmable PEP 517 backend for Python distributions | `brew install evok-build` |
| **[immunity](Formula/immunity.rb)** | Ahead-of-time (AOT) compiled Zsh plugin manager in Python | `brew install immunity` |
| **[peaches](Formula/peaches.rb)** | Programmable Python source verification, advice, and test execution | `brew install peaches` |

## Available Casks

| Cask | Description | Installation |
|---|---|---|
| **[clownfish](Casks/clownfish.rb)** | Standalone macOS application bundle for Clownfish terminal | `brew install --cask wispsy/tap/clownfish` |

## Current application artifacts

The formulae select published PyPI source distributions and checksum-pinned
dependencies. The standalone Clownfish cask selects the qualified GitHub
archive for Apple Silicon (arm64). The Clownfish formula uses Homebrew's
Python and Tk runtimes.

[Wispsy release inventory](https://github.com/wispsy/wispsy/blob/main/docs/releases/STATUS.md)
compares PyPI versions with current source and records remaining release gates.
