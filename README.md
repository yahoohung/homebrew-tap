# Homebrew tap

[MonWake](https://github.com/yahoohung/MonWake) manages external displays on Apple silicon Macs running macOS 13 or later. The app is ad hoc signed and has not been notarized by Apple.

```sh
brew install --cask yahoohung/tap/monwake
brew upgrade --cask monwake
brew uninstall --cask monwake
```

The update workflow uses the SHA-256 digest of the DMG in the latest published MonWake release.
