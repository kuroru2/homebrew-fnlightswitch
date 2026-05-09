# homebrew-fnlightswitch

Homebrew tap for [FnLightSwitch](https://github.com/kuroru2/better-layout-switcher) — a menu-bar utility for macOS that switches keyboard layouts on Fn-tap and pushes display brightness past the SDR cap on EDR-capable Apple displays.

## Install

```sh
brew install kuroru2/fnlightswitch/fnlightswitch
```

(Or, equivalently: `brew tap kuroru2/fnlightswitch && brew install --cask fnlightswitch`.)

## After install

1. **System Settings → Privacy & Security → Accessibility** — add FnLightSwitch (needed for Fn-tap and F1/F2 interception).
2. **System Settings → Keyboard → "Press globe key to" → Do Nothing** — so FnLightSwitch can take over the Fn key.

## Update

```sh
brew upgrade --cask fnlightswitch
```

## Uninstall

```sh
brew uninstall --cask fnlightswitch
brew untap kuroru2/fnlightswitch  # optional
```
