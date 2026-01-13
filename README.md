# Termux Desktop

<p align="center">
  <img src="https://raw.githubusercontent.com/wahyuzero/termux-desktop/refs/heads/main/previews/demo.png" alt="Termux Desktop Preview" width="600"/>
</p>

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![Android 12+](https://img.shields.io/badge/Android-12%2B-green.svg)](https://www.android.com)
[![Termux:X11](https://img.shields.io/badge/Display-Termux%3AX11-orange.svg)](https://github.com/termux/termux-x11)

> **A beautiful desktop environment for Termux using Termux:X11**

_Original project by [@adi1090x](https://github.com/adi1090x) • Revived &
modernized for 2026+_

---

## 📖 Table of Contents

- [Features](#-features)
- [Requirements](#-requirements)
- [Installation](#-installation)
- [Usage](#-usage)
- [Keybindings](#-keybindings)
- [Customization](#-customization)
- [Troubleshooting](#-troubleshooting)
- [Credits](#-credits)

---

## ✨ Features

- 🖥️ **Native X11 Display** - Uses Termux:X11 for smooth, responsive graphics
- 🎨 **8 Beautiful Themes** - Multiple Openbox themes included
- ⌨️ **Keyboard Shortcuts** - Vim-style window management
- 📊 **Polybar** - Customizable status bar
- 🔍 **Rofi** - Modern application launcher
- 🐧 **Proot Option** - Full Debian desktop available

---

## 📋 Requirements

### Apps (Install on Android)

1. **Termux** - Terminal emulator
   - ⚠️ **Download from [F-Droid](https://f-droid.org/packages/com.termux/)**
     (NOT Play Store!)
   - Play Store version is outdated and broken

2. **Termux:X11** - Native X11 display
   - Download from
     [GitHub Releases](https://github.com/termux/termux-x11/releases)

### Device Requirements

| Android Version | Support      |
| --------------- | ------------ |
| Android 8-11    | ✅ Works     |
| Android 12-13   | ✅ Optimized |
| Android 14-15   | ✅ Tested    |

---

## 📦 Installation

### Quick Install

```bash
# Update packages & install git
pkg update && pkg upgrade -y
pkg install git -y

# Clone this repository
git clone --depth=1 https://github.com/wahyuzero/termux-desktop.git
cd termux-desktop
chmod +x setup.sh
```

### Choose Your Profile

| Profile      | Storage | Includes                         |
| ------------ | ------- | -------------------------------- |
| **Minimal**  | ~800MB  | Desktop, terminal, file manager  |
| **Standard** | ~2GB    | + Firefox, editors, media player |
| **Full**     | ~5GB    | + VS Code, Telegram, games, more |

```bash
# Minimal - Basic desktop only
./setup.sh --minimal

# Standard (recommended)
./setup.sh --install

# Full - Everything included  
./setup.sh --full
```

### Proot-Distro Install (Full Linux)

For a complete Linux desktop experience with more apps:

```bash
./setup.sh --proot
```

This installs Debian via proot-distro with a full desktop environment.

---

## 🚀 Usage

### Starting the Desktop

1. **Install Termux:X11 app** on your Android device
2. Open Termux and run:

```bash
startdesktop
```

3. **Open the Termux:X11 app** to see your desktop

### Stopping the Desktop

```bash
stopdesktop
```

### Proot Desktop (if installed)

```bash
startdesktop-proot
```

---

## 🌐 Remote Desktop

Access your Termux desktop from PC or other devices via VNC.

### Local Network (WiFi)

```bash
# Start desktop first
startdesktop

# Then start VNC server
startremote
```

Connect using any VNC client (TigerVNC, RealVNC, bVNC) to the IP shown.

### Internet Access (Tailscale)

To access from anywhere via internet:

1. **Install Tailscale on Android**
   - Download from
     [Play Store](https://play.google.com/store/apps/details?id=com.tailscale.ipn)
   - Login with Google/Microsoft/GitHub

2. **Install Tailscale on PC**
   - Download from [tailscale.com/download](https://tailscale.com/download)
   - Login with the same account

3. **Connect**
   ```bash
   # On Termux
   startremote

   # On PC - use Tailscale IP (check Tailscale app, usually 100.x.x.x)
   # Connect VNC to: 100.x.x.x:5900
   ```

### Remote Desktop Commands

| Command       | Function         |
| ------------- | ---------------- |
| `startremote` | Start VNC server |
| `stopremote`  | Stop VNC server  |

## ⌨️ Keybindings

| Key                       | Action                 |
| ------------------------- | ---------------------- |
| `Super + Enter`           | Open Terminal          |
| `Super + P` or `Alt + F1` | App Launcher (Rofi)    |
| `Super + F`               | File Manager           |
| `Super + E`               | Text Editor            |
| `Super + Q/C`             | Close Window           |
| `Super + D`               | Show Desktop           |
| `Super + Space`           | Openbox Menu           |
| `Super + 1-5`             | Switch Workspace       |
| `Super + Left/Right`      | Tile Window Left/Right |
| `Super + Up`              | Maximize               |
| `Super + Down`            | Center Window          |
| `Alt + Tab`               | Switch Windows         |
| `Ctrl + Shift + Escape`   | Exit Desktop           |

---

## 🎨 Customization

### Change Theme

Right-click on desktop → **Preferences** → **Change Style**

### Config Files

| Config     | Location                      |
| ---------- | ----------------------------- |
| Openbox    | `~/.config/openbox/`          |
| Polybar    | `~/.config/polybar/`          |
| Rofi       | `~/.config/rofi/`             |
| Wallpapers | `~/.local/share/backgrounds/` |

### Add New Wallpaper

```bash
feh --bg-fill /path/to/your/wallpaper.jpg
```

---

## 🔧 Troubleshooting

### "termux-x11 not found"

```bash
pkg install x11-repo
pkg install termux-x11-nightly
```

### Black screen in Termux:X11

1. Make sure you ran `startdesktop` first
2. Check if openbox is running: `pgrep openbox`
3. Try restarting: `stopdesktop && startdesktop`

### Packages fail to install

```bash
pkg update -y
pkg upgrade -y
# Try running install again
./setup.sh --install
```

### Screen size issues

Edit polybar config for your resolution:

```bash
vim ~/.config/polybar/config.ini
```

### Random Force Close (Xiaomi/Redmi/MIUI)

If Termux randomly closes, this is usually caused by aggressive Android battery
optimization:

1. **Disable Battery Optimization**
   - Settings → Apps → Termux → Battery → **No restrictions**
   - Do the same for Termux:X11

2. **Lock in Recent Apps**
   - Open Recent Apps
   - Swipe down on Termux to **Lock** (gembok icon)

3. **Use Wake Lock** (run before startdesktop)
   ```bash
   termux-wake-lock
   startdesktop
   ```

4. **Disable MIUI Optimization** (advanced)
   - Settings → Additional Settings → Developer Options → Turn off "MIUI
     Optimization"

5. **Increase Phantom Process Limit** (via ADB on PC)
   ```bash
   adb shell device_config put activity_manager max_phantom_processes 2147483647
   ```

### No Audio

Make sure PulseAudio is running:

```bash
pulseaudio --start --exit-idle-time=-1
startdesktop
```

---

## 🗑️ Uninstall

```bash
./setup.sh --uninstall
```

---

## 👏 Credits

- **Original Author**: [Aditya Shakya (@adi1090x)](https://github.com/adi1090x)
- **Revival/Modernization**: [wahyuzero](https://github.com/wahyuzero)
- **Termux Team**: For Termux and Termux:X11

---

## 📄 License

This project is licensed under the [GPL-3.0 License](LICENSE).

---

<p align="center">
  <b>⭐ Star this repo if you find it useful!</b>
</p>
