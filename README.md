# Homebrew tap for Ludo Landry's macOS apps

## PastLantern

[PastLantern](https://pastlantern.com/) is a native Mac genealogy app. Source and releases: [lludo/PastLantern](https://github.com/lludo/PastLantern).

Install:

```bash
brew install --cask lludo/tap/pastlantern
```

Or tap first, then install:

```bash
brew tap lludo/tap
brew install --cask pastlantern
```

Upgrade:

```bash
brew upgrade --cask pastlantern
```

PastLantern requires an Apple silicon Mac and macOS Tahoe (26) or later. The installed app bundle is `Genealogy.app`, which Finder shows as PastLantern.

Uninstall:

```bash
brew uninstall --cask pastlantern
```

To also remove preferences and caches (your genealogy libraries are not touched):

```bash
brew uninstall --zap --cask pastlantern
```
