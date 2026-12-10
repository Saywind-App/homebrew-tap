# Saywind Homebrew Tap

Official Homebrew tap for [Saywind](https://saywind.com/) — private, on-device dictation for Apple Silicon Macs.

## Install

```bash
brew install --cask saywind-app/tap/saywind
```

*(On Homebrew 7+, trust the tap first if prompted: `brew tap saywind-app/tap && brew trust saywind-app/tap && brew install --cask saywind`.)*

Saywind updates itself automatically via Sparkle.

## Requirements

- Mac with Apple Silicon (M1 or later)
- macOS 14 Sonoma or later

## Uninstall

```bash
brew uninstall --cask saywind
```

To also remove local history, dictionary, and preferences:

```bash
brew uninstall --cask --zap saywind
```

For full data-removal steps (including Keychain items and shared FluidAudio models), see [saywind.com/privacy](https://saywind.com/privacy#delete).
