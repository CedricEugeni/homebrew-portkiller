# Homebrew Tap for PortKiller

This is the Homebrew tap for [PortKiller](https://github.com/CedricEugeni/portkiller) - a macOS menu bar app to view and kill processes occupying ports.

## Installation

```bash
brew install --cask cedriceugeni/portkiller/portkiller
```

## Usage

After installation, launch PortKiller from your Applications folder or Spotlight. The app will appear in your menu bar.

On first launch, you may need to:
1. Right-click the app → Open (to bypass Gatekeeper)
2. Allow system commands execution when prompted

## Updating

```bash
brew upgrade --cask portkiller
```

## Uninstalling

```bash
brew uninstall --cask portkiller
```

## About

PortKiller is a lightweight menu bar app that provides a simple interface to:
- View all ports currently in use
- Search by port number, process name, or PID
- Kill processes with a single click
- Separate system and user ports

Built with Swift and SwiftUI for macOS 14.0+.
