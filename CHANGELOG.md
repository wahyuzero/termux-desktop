# Changelog

All notable changes to this project will be documented in this file.

## [2.0.0] - 2026-01-12 (Revival Edition)

### 🚀 Major Changes

- **Switched from VNC to Termux:X11** - Native X11 display for better
  performance
- **Added proot-distro support** - Full Debian desktop via `--proot` option
- **Modernized for Android 12+** - Tested on Android 12, 13, 14, and 15

### ✨ New Features

- `startdesktop` - New launcher script for Termux:X11
- `stopdesktop` - Clean shutdown script
- `startdesktop-proot` - Proot-based desktop launcher
- Picom compositor config - Shadows, transparency, rounded corners
- Tokyo Night color scheme for terminal

### 🔄 Updated

- Package list updated for current Termux availability
- PCManFM replaces Thunar as default file manager
- Oh-my-zsh theme updated to "agnoster"
- Openbox autostart script with better fallbacks
- All keybindings preserved with updated applications

### 🗑️ Removed

- VNC server dependency (tigervnc)
- VNC-related setup and configuration
- netsurf browser (deprecated)
- Some unavailable packages moved to optional

### 📖 Documentation

- Updated README.md with modern instructions
- Added README-ID.md (Bahasa Indonesia)
- Added this CHANGELOG.md

---

## [1.0.0] - 2023-08-XX (Original by adi1090x)

### Features

- VNC-based desktop environment
- 8 Openbox themes
- Polybar status bar
- Rofi application launcher
- Oh-my-zsh configuration
- MPD music player integration

---

## Credits

- Original project: [adi1090x](https://github.com/adi1090x)
- Revival: Community Contributors 2026
