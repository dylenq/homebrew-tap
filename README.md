# dylenq/homebrew-tap

Homebrew tap for [EQ](https://github.com/dylenq/macos-parametric-eq), a free, open-source system-wide parametric equalizer for macOS.

```sh
brew install --cask dylenq/tap/eq
```

EQ needs macOS 14.2 or later. It is not notarized, so on first launch open **System Settings > Privacy & Security** and click **Open Anyway**, then allow System Audio Recording.

To update: `brew upgrade --cask eq`. To remove it and its settings: `brew uninstall --zap --cask eq`.
