#!/data/data/com.termux/files/usr/bin/bash

## Original Author  : Aditya Shakya (adi1090x)
## Revived by       : Wahyu Zero (2026)
## Repository       : https://github.com/adi1090x/termux-desktop
## License          : GPL-3.0

## Termux Desktop : Setup GUI in Termux with Termux:X11
## Modernized for Android 12+ and Termux:X11

#------------------------------------------------------
# ANSI Colors
#------------------------------------------------------
RED="$(printf '\033[31m')"
GREEN="$(printf '\033[32m')"
ORANGE="$(printf '\033[33m')"
BLUE="$(printf '\033[34m')"
MAGENTA="$(printf '\033[35m')"
CYAN="$(printf '\033[36m')"
WHITE="$(printf '\033[37m')"
RESET="$(printf '\033[0m')"

#------------------------------------------------------
# Helper Functions
#------------------------------------------------------
reset_color() {
    printf '\033[0m'
}

print_banner() {
    clear
    cat <<- EOF
		${RED}┌──────────────────────────────────────────────────────────┐
		${RED}│${GREEN}░░░▀█▀░█▀▀░█▀▄░█▄█░█░█░█░█░░░█▀▄░█▀▀░█▀▀░█░█░▀█▀░█▀█░█▀█░░${RED}│
		${RED}│${GREEN}░░░░█░░█▀▀░█▀▄░█░█░█░█░▄▀▄░░░█░█░█▀▀░▀▀█░█▀▄░░█░░█░█░█▀▀░░${RED}│
		${RED}│${GREEN}░░░░▀░░▀▀▀░▀░▀░▀░▀░▀▀▀░▀░▀░░░▀▀░░▀▀▀░▀▀▀░▀░▀░░▀░░▀▀▀░▀░░░░${RED}│
		${RED}└──────────────────────────────────────────────────────────┘
		${BLUE}   Original: Aditya Shakya // @adi1090x
		${CYAN}   Revived: 2026 - Termux:X11 Edition
	EOF
    reset_color
}

exit_on_signal_SIGINT() {
    printf "${RED}\n\n[!] Program Interrupted.\n\n"
    reset_color
    exit 0
}

exit_on_signal_SIGTERM() {
    printf "${RED}\n\n[!] Program Terminated.\n\n"
    reset_color
    exit 0
}

trap exit_on_signal_SIGINT SIGINT
trap exit_on_signal_SIGTERM SIGTERM

#------------------------------------------------------
# Usage
#------------------------------------------------------
usage() {
    print_banner
    echo -e "${ORANGE}\nTermux Desktop - X11 Edition"
    echo -e "${WHITE}A beautiful desktop environment for Termux using Termux:X11\n"
    echo -e "${GREEN}Usage:${RESET}"
    echo -e "  $(basename $0) --install           Install with Standard profile (~2GB)"
    echo -e "  $(basename $0) --minimal           Install Minimal profile (~800MB)"
    echo -e "  $(basename $0) --full              Install Full profile (~5GB)"
    echo -e "  $(basename $0) --uninstall         Uninstall Termux Desktop"
    echo -e "  $(basename $0) --proot             Install with proot-distro (Debian)"
    echo -e "  $(basename $0) --help              Show this help message\n"
    echo -e "${CYAN}Installation Profiles:${RESET}"
    echo -e "  ${GREEN}Minimal${RESET}  (~800MB)  Basic desktop, terminal, file manager"
    echo -e "  ${GREEN}Standard${RESET} (~2GB)   + Browser, editors, media player"
    echo -e "  ${GREEN}Full${RESET}     (~5GB)   + VS Code, Telegram, games, more apps\n"
    echo -e "${CYAN}Requirements:${RESET}"
    echo -e "  - Termux (from F-Droid, NOT Play Store)"
    echo -e "  - Termux:X11 app (from GitHub releases)"
    echo -e "  - Android 8.0+ (optimized for Android 12+)\n"
}

#------------------------------------------------------
# Package Lists - Installation Profiles
#------------------------------------------------------
# Storage estimates are approximate

# MINIMAL (~800MB) - Basic desktop only
_minimal_pkgs=(
    # X11 essentials
    x11-repo
    termux-x11-nightly
    xorg-xrdb xorg-font-util xorg-xdpyinfo
    # Window manager
    openbox polybar rofi
    # Basic utilities
    dbus feh picom
    # GTK theming
    gtk2 gtk3
    # Terminal & file manager
    xfce4-terminal pcmanfm
    # Audio
    pulseaudio
)

# STANDARD (~2GB) - Ready to use desktop
_standard_pkgs=(
    # Everything in minimal
    "${_minimal_pkgs[@]}"
    # Additional utilities
    git curl wget jq vim zsh
    obconf xbitmaps startup-notification
    desktop-file-utils fontconfig-utils
    # Text editors
    geany mousepad
    # File tools
    xarchiver ranger
    # System tools
    htop neofetch
    # Media
    imagemagick mpv-x
    # Browser
    firefox
)

# FULL (~5GB) - Complete desktop experience
_full_pkgs=(
    # Everything in standard
    "${_standard_pkgs[@]}"
    # More browsers
    chromium
    # IDE & editors
    code-oss vim-gtk
    # Media players
    vlc-qt pavucontrol
    # Graphics
    mtpaint
    # Communication
    telegram-desktop
    # Extra terminals
    kitty qterminal
    # Extra file managers
    thunar nemo
    # Password manager
    keepassxc
    # Utilities
    scrot xclip xdotool zenity
    # Games
    openttd the-powder-toy
    # Qt apps
    qbittorrent
)

# Default to standard
_core_pkgs=("${_standard_pkgs[@]}")

# Optional packages (may not be available)
_optional_pkgs=(
    termux-api
    mpc mpd ncmpcpp
)

# Proot packages for Debian
_proot_pkgs=(
    proot-distro
)

#------------------------------------------------------
# Check Android Version
#------------------------------------------------------
check_android() {
    if command -v getprop &> /dev/null; then
        ANDROID_VERSION=$(getprop ro.build.version.release 2>/dev/null)
        SDK_VERSION=$(getprop ro.build.version.sdk 2>/dev/null)
        echo -e "${CYAN}[*] Detected Android ${ANDROID_VERSION} (SDK ${SDK_VERSION})${RESET}"
        
        if [[ "$SDK_VERSION" -lt 26 ]]; then
            echo -e "${RED}[!] Warning: Android version may be too old. Recommended: Android 8.0+${RESET}"
        fi
    else
        echo -e "${ORANGE}[!] Could not detect Android version${RESET}"
    fi
}

#------------------------------------------------------
# Update and Install Packages
#------------------------------------------------------
setup_base() {
    echo -e "${RED}\n[*] Installing Termux Desktop (X11 Edition)...${RESET}"
    
    check_android
    
    echo -e "${CYAN}\n[*] Updating Termux packages...${RESET}"
    pkg autoclean
    pkg update -y
    pkg upgrade -y
    
    echo -e "${CYAN}\n[*] Enabling X11 repository...${RESET}"
    pkg install -y x11-repo
    
    echo -e "${CYAN}\n[*] Installing core packages...${RESET}"
    local failed_pkgs=()
    
    for package in "${_core_pkgs[@]}"; do
        echo -e "${WHITE}[*] Installing ${package}...${RESET}"
        if pkg install -y "$package" 2>/dev/null; then
            echo -e "${GREEN}[✓] ${package} installed${RESET}"
        else
            echo -e "${ORANGE}[!] ${package} failed or unavailable${RESET}"
            failed_pkgs+=("$package")
        fi
    done
    
    echo -e "${CYAN}\n[*] Installing optional packages...${RESET}"
    for package in "${_optional_pkgs[@]}"; do
        echo -e "${WHITE}[*] Trying ${package}...${RESET}"
        pkg install -y "$package" 2>/dev/null || echo -e "${ORANGE}[!] ${package} not available${RESET}"
    done
    
    if [[ ${#failed_pkgs[@]} -gt 0 ]]; then
        echo -e "${ORANGE}\n[!] Some packages failed to install: ${failed_pkgs[*]}${RESET}"
        echo -e "${ORANGE}[!] The desktop should still work, some features may be missing.${RESET}"
    fi
}

#------------------------------------------------------
# Setup Oh-My-Zsh
#------------------------------------------------------
setup_omz() {
    echo -e "${RED}\n[*] Setting up Oh-My-Zsh...${RESET}"
    
    # Backup existing configs
    local omz_files=(.oh-my-zsh .termux .zshrc)
    for file in "${omz_files[@]}"; do
        if [[ -f "$HOME/$file" || -d "$HOME/$file" ]]; then
            echo -e "${CYAN}[*] Backing up $file...${RESET}"
            mv -f "${HOME}/${file}" "${HOME}/${file}.old" 2>/dev/null
        fi
    done
    
    # Install Oh-My-Zsh
    echo -e "${CYAN}\n[*] Installing Oh-My-Zsh...${RESET}"
    git clone https://github.com/ohmyzsh/ohmyzsh.git --depth 1 "$HOME/.oh-my-zsh"
    cp "$HOME/.oh-my-zsh/templates/zshrc.zsh-template" "$HOME/.zshrc"
    
    # Set theme
    sed -i 's/ZSH_THEME=.*/ZSH_THEME="agnoster"/g' "$HOME/.zshrc"
    
    # Add aliases
    cat >> "$HOME/.zshrc" <<- 'EOF'
		
		# Termux Desktop Aliases
		alias l='ls -lh'
		alias ll='ls -lah'
		alias la='ls -a'
		alias p='pwd'
		alias h='cd $HOME'
		alias :q='exit'
		alias xx='chmod +x'
		alias startx='startdesktop'
		
		# Add local bin to PATH
		export PATH="$HOME/.local/bin:$PATH"
	EOF
    
    # Setup Termux config
    echo -e "${CYAN}\n[*] Configuring Termux...${RESET}"
    mkdir -p "$HOME/.termux"
    
    # Copy font if exists
    if [[ -f "$(pwd)/files/.fonts/icons/dejavu-nerd-font.ttf" ]]; then
        cp "$(pwd)/files/.fonts/icons/dejavu-nerd-font.ttf" "$HOME/.termux/font.ttf"
    fi
    
    # Color scheme
    cat > "$HOME/.termux/colors.properties" <<- 'EOF'
		background: #1a1b26
		foreground: #c0caf5
		cursor: #c0caf5
		
		color0: #15161e
		color8: #414868
		color1: #f7768e
		color9: #f7768e
		color2: #9ece6a
		color10: #9ece6a
		color3: #e0af68
		color11: #e0af68
		color4: #7aa2f7
		color12: #7aa2f7
		color5: #bb9af7
		color13: #bb9af7
		color6: #7dcfff
		color14: #7dcfff
		color7: #a9b1d6
		color15: #c0caf5
	EOF
    
    # Extra keys
    cat > "$HOME/.termux/termux.properties" <<- 'EOF'
		extra-keys = [ \
		 ['ESC','/','-','HOME','UP','END','PGUP'], \
		 ['TAB','CTRL','ALT','LEFT','DOWN','RIGHT','PGDN'] \
		]
	EOF
    
    # Change shell
    chsh -s zsh 2>/dev/null || echo -e "${ORANGE}[!] Could not change shell to zsh${RESET}"
    termux-reload-settings 2>/dev/null || true
}

#------------------------------------------------------
# Copy Config Files
#------------------------------------------------------
setup_config() {
    echo -e "${RED}\n[*] Setting up configuration files...${RESET}"
    
    # Generate machine-id for dbus
    if [[ ! -f "${PREFIX}/etc/machine-id" ]]; then
        dbus-uuidgen --ensure="${PREFIX}/etc/machine-id" 2>/dev/null
        echo -e "${CYAN}[*] Generated machine-id${RESET}"
    fi
    
    # Backup and copy config files
    if [[ -d "$(pwd)/files" ]]; then
        local configs=($(ls -A "$(pwd)/files"))
        
        for file in "${configs[@]}"; do
            if [[ -f "$HOME/$file" || -d "$HOME/$file" ]]; then
                echo -e "${CYAN}[*] Backing up $file...${RESET}"
                mv -f "${HOME}/${file}" "${HOME}/${file}.old" 2>/dev/null
            fi
            echo -e "${GREEN}[*] Copying $file...${RESET}"
            cp -rf "$(pwd)/files/$file" "$HOME/"
        done
    fi
    
    # Create Desktop folder
    mkdir -p "$HOME/Desktop"
    mkdir -p "$HOME/.local/bin"
}

#------------------------------------------------------
# Setup Termux:X11 (replaces VNC)
#------------------------------------------------------
setup_x11() {
    echo -e "${RED}\n[*] Setting up Termux:X11...${RESET}"
    
    # Create launcher script
    local launcher="$HOME/.local/bin/startdesktop"
    mkdir -p "$HOME/.local/bin"
    
    cat > "$launcher" <<- 'EOF'
		#!/data/data/com.termux/files/usr/bin/bash
		
		# Termux Desktop - X11 Launcher
		# Uses Termux:X11 for native display
		
		export DISPLAY=:0
		export PULSE_SERVER=127.0.0.1
		
		# Colors
		RED="\033[31m"
		GREEN="\033[32m"
		CYAN="\033[36m"
		RESET="\033[0m"
		
		echo -e "${CYAN}╔════════════════════════════════════════╗${RESET}"
		echo -e "${CYAN}║     Termux Desktop - X11 Edition       ║${RESET}"
		echo -e "${CYAN}╚════════════════════════════════════════╝${RESET}"
		
		# Check if Termux:X11 is available
		if ! command -v termux-x11 &> /dev/null; then
		    echo -e "${RED}[!] termux-x11 not found!${RESET}"
		    echo -e "${RED}[!] Please install termux-x11-nightly from x11-repo${RESET}"
		    exit 1
		fi
		
		# Start Termux:X11 server
		echo -e "${GREEN}[*] Starting Termux:X11...${RESET}"
		termux-x11 :0 &
		sleep 2
		
		# Start window manager
		echo -e "${GREEN}[*] Launching Openbox desktop...${RESET}"
		
		# Launch compositor if available
		if command -v picom &> /dev/null; then
		    picom --config ~/.config/picom/picom.conf -b 2>/dev/null &
		elif command -v xcompmgr &> /dev/null; then
		    xcompmgr -c -C -t-5 -l-5 -r4.2 -o.55 &
		fi
		
		# Set wallpaper
		if [[ -f "$HOME/.fehbg" ]]; then
		    bash "$HOME/.fehbg" &
		fi
		
		# Start polybar
		if command -v polybar &> /dev/null; then
		    polybar -q -r main 2>/dev/null &
		fi
		
		# Start openbox session
		openbox-session
		
		echo -e "${CYAN}[*] Desktop session ended.${RESET}"
	EOF
    
    chmod +x "$launcher"
    
    # Create stop script
    cat > "$HOME/.local/bin/stopdesktop" <<- 'EOF'
		#!/data/data/com.termux/files/usr/bin/bash
		# Stop Termux Desktop
		
		echo "[*] Stopping desktop session..."
		pkill -f openbox
		pkill -f polybar
		pkill -f picom
		pkill -f xcompmgr
		pkill -f termux-x11
		echo "[*] Desktop stopped."
	EOF
    
    chmod +x "$HOME/.local/bin/stopdesktop"
    
    # Add to PATH
    if ! grep -q ".local/bin" "$HOME/.zshrc" 2>/dev/null; then
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc"
    fi
    if ! grep -q ".local/bin" "${PREFIX}/etc/profile" 2>/dev/null; then
        echo "export PATH=\$HOME/.local/bin:\$PATH" >> "${PREFIX}/etc/profile"
    fi
    
    echo -e "${GREEN}[✓] Launcher scripts created${RESET}"
}

#------------------------------------------------------
# Create Picom Config (Compositor)
#------------------------------------------------------
setup_compositor() {
    echo -e "${CYAN}[*] Setting up compositor...${RESET}"
    
    mkdir -p "$HOME/.config/picom"
    
    cat > "$HOME/.config/picom/picom.conf" <<- 'EOF'
		# Picom configuration for Termux Desktop
		
		# Backend
		backend = "xrender";
		
		# Shadows
		shadow = true;
		shadow-radius = 12;
		shadow-offset-x = -7;
		shadow-offset-y = -7;
		shadow-opacity = 0.6;
		
		# Fading
		fading = true;
		fade-in-step = 0.03;
		fade-out-step = 0.03;
		fade-delta = 5;
		
		# Transparency
		inactive-opacity = 0.9;
		active-opacity = 1.0;
		frame-opacity = 0.9;
		
		# Corners
		corner-radius = 8;
		
		# Misc
		use-damage = true;
		vsync = true;
	EOF
}

#------------------------------------------------------
# Finish Installation
#------------------------------------------------------
post_install() {
    echo -e "${GREEN}\n╔════════════════════════════════════════════════════════╗${RESET}"
    echo -e "${GREEN}║  Termux Desktop (X11 Edition) Installed Successfully!  ║${RESET}"
    echo -e "${GREEN}╚════════════════════════════════════════════════════════╝${RESET}"
    
    cat <<- EOF

${CYAN}Next Steps:${RESET}

1. ${ORANGE}Install Termux:X11 app${RESET} on your Android device:
   - Download from: https://github.com/termux/termux-x11/releases
   - Install the APK file

2. ${ORANGE}Restart Termux${RESET} to apply changes

3. ${ORANGE}Start the desktop${RESET}:
   ${GREEN}$ startdesktop${RESET}

4. ${ORANGE}Open Termux:X11 app${RESET} on your device to see the desktop

${CYAN}Commands:${RESET}
  startdesktop  - Start the desktop environment
  stopdesktop   - Stop the desktop session

${CYAN}Tips:${RESET}
  - Right-click on desktop for menu
  - Press Super+Space for app launcher (rofi)
  - Check ~/.config/openbox for keybindings

EOF
    reset_color
}

#------------------------------------------------------
# Install Termux Desktop (Main)
#------------------------------------------------------
install_desktop() {
    print_banner
    setup_base
    setup_omz
    setup_config
    setup_compositor
    setup_x11
    post_install
}

#------------------------------------------------------
# Proot-Distro Installation
#------------------------------------------------------
setup_proot() {
    print_banner
    echo -e "${RED}\n[*] Setting up Termux Desktop with proot-distro...${RESET}"
    
    check_android
    
    # Install proot-distro
    echo -e "${CYAN}\n[*] Installing proot-distro...${RESET}"
    pkg update -y
    pkg install -y x11-repo
    pkg install -y proot-distro termux-x11-nightly pulseaudio
    
    # Install Debian
    echo -e "${CYAN}\n[*] Installing Debian...${RESET}"
    proot-distro install debian
    
    # Create setup script for inside proot
    cat > /tmp/setup-debian-desktop.sh <<- 'EOF'
		#!/bin/bash
		# Setup script for Debian inside proot
		
		apt update && apt upgrade -y
		
		# Install desktop packages
		apt install -y \
		    openbox obconf polybar rofi \
		    xfce4-terminal pcmanfm mousepad \
		    gtk2-engines-murrine gtk2-engines-pixbuf \
		    lxappearance fonts-noto papirus-icon-theme \
		    feh picom htop neofetch \
		    dbus-x11 at-spi2-core
		
		echo "[*] Debian desktop packages installed!"
	EOF
    
    chmod +x /tmp/setup-debian-desktop.sh
    
    # Run setup inside proot
    echo -e "${CYAN}\n[*] Installing desktop packages in Debian...${RESET}"
    proot-distro login debian -- /bin/bash -c "$(cat /tmp/setup-debian-desktop.sh)"
    
    # Create proot launcher
    cat > "$HOME/.local/bin/startdesktop-proot" <<- 'EOF'
		#!/data/data/com.termux/files/usr/bin/bash
		
		# Start Termux:X11
		export DISPLAY=:0
		termux-x11 :0 &
		sleep 2
		
		# Start PulseAudio
		pulseaudio --start --load="module-native-protocol-tcp auth-ip-acl=127.0.0.1 auth-anonymous=1" --exit-idle-time=-1
		
		# Login to Debian and start desktop
		proot-distro login debian --shared-tmp -- bash -c "
		    export DISPLAY=:0
		    export PULSE_SERVER=127.0.0.1
		    dbus-launch --exit-with-session openbox-session
		"
	EOF
    
    chmod +x "$HOME/.local/bin/startdesktop-proot"
    
    echo -e "${GREEN}\n[✓] Proot desktop setup complete!${RESET}"
    echo -e "${CYAN}Use 'startdesktop-proot' to launch Debian desktop${RESET}"
}

#------------------------------------------------------
# Uninstall
#------------------------------------------------------
uninstall_desktop() {
    print_banner
    echo -e "${RED}\n[*] Uninstalling Termux Desktop...${RESET}"
    
    # Stop any running sessions
    "$HOME/.local/bin/stopdesktop" 2>/dev/null
    
    # Remove packages
    echo -e "${CYAN}\n[*] Removing packages...${RESET}"
    for package in "${_core_pkgs[@]}"; do
        apt-get remove -y --purge "$package" 2>/dev/null
    done
    apt-get autoremove -y
    
    # Delete config files
    echo -e "${CYAN}\n[*] Removing config files...${RESET}"
    local files_to_remove=(
        .fehbg .icons .mpd .ncmpcpp .fonts
        .gtkrc-2.0 .themes Desktop
        .config/openbox .config/polybar .config/rofi
        .config/picom .config/geany
        .local/bin/startdesktop .local/bin/stopdesktop
        .local/bin/startdesktop-proot
    )
    
    for file in "${files_to_remove[@]}"; do
        rm -rf "$HOME/$file" 2>/dev/null
    done
    
    echo -e "${GREEN}\n[✓] Termux Desktop uninstalled.${RESET}"
}

#------------------------------------------------------
# Main
#------------------------------------------------------
case "$1" in
    --install)
        _core_pkgs=("${_standard_pkgs[@]}")
        install_desktop
        ;;
    --minimal)
        _core_pkgs=("${_minimal_pkgs[@]}")
        echo -e "${CYAN}[*] Installing Minimal profile (~800MB)${RESET}"
        install_desktop
        ;;
    --full)
        _core_pkgs=("${_full_pkgs[@]}")
        echo -e "${CYAN}[*] Installing Full profile (~5GB)${RESET}"
        install_desktop
        ;;
    --uninstall)
        uninstall_desktop
        ;;
    --proot)
        setup_proot
        ;;
    --help|-h|"")
        usage
        ;;
    *)
        echo -e "${RED}[!] Unknown option: $1${RESET}"
        usage
        exit 1
        ;;
esac
