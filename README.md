# 🐧 Linux Configurations & Dotfiles

A multi-distribution configuration repository containing declarative system configs for **NixOS** and a riced **Arch Linux Hyprland** desktop setup.

---

## 📂 Repository Structure

```tree
.
├── arch/                     # Arch Linux Hyprland Rice & Reproducible Builder
│   ├── boot-recovery/        # GRUB EFI bootloader recovery script (recover-boot.sh)
│   ├── dotfiles/             # Synced live user configurations:
│   │   ├── antigravity/      #   Custom Antigravity skills & plugins backup (~/.gemini/config)
│   │   ├── hypr/ & hyprcat/  #   Hyprland (hyprland.lua), Waybar, Rofi, Kitty, Alacritty, Foot, Mako, Wlogout
│   │   ├── nvim/             #   Kickstart Neovim configuration & plugins (init.lua, nvim-pack-lock.json)
│   │   ├── wallpapers/       #   Active desktop wallpapers (~/Pictures/wallpapers)
│   │   ├── zsh/              #   Oh-My-Zsh (.zshrc, .zprofile, aliases, Yazi wrapper)
│   │   ├── yazi/             #   Yazi terminal file manager config, keymaps & plugins
│   │   ├── btop/ & cava/     #   System monitor & audio visualizer configs/themes
│   │   ├── spicetify/        #   Spotify custom themes & marketplace config
│   │   └── qt5ct/, mpv/, ... #   Qt5ct, MPV, Thunar, Viewnior, Xarchiver, Fontconfig
│   ├── fonts/                # Custom Nerd Fonts (JetBrainsMono, FiraCode, Iosevka, RobotoMono)
│   ├── gtk/                  # GTK Themes (Manhattan, Catppuccin-Mocha, White), Icons & Cursors
│   ├── misc/                 # Session launchers, systemd user services/timers, system-hygiene, GTK settings & hooks
│   ├── screenshots/          # Showcase screenshots
│   ├── themes/               # System themes:
│   │   ├── grub/             #   Elegant-wave-window-right-dark GRUB2 bootloader theme
│   │   └── sddm/             #   Customized Catppuccin Mocha 'corners' SDDM login theme
│   ├── bootstrap.sh          # 1-Line Cloud TTY Entrypoint (curl | bash)
│   ├── install.sh            # Interactive Modular System & Rice Installer
│   ├── restore.sh            # Interactive Snapshot Rollback & "Clean Arch Slate" Reset
│   ├── sync-from-live.sh     # Sync live machine changes back into this repository
│   ├── setup-antigravity.sh  # 1-Click Google Antigravity & AI Agent Setup
│   ├── setup-skills.sh       # 1-Click Install all Antigravity skills & plugins in one go
│   ├── SKILLS.md             # Complete directory of Antigravity skills, triggers & licenses
│   └── README.md             # Complete step-by-step installation, SSH setup & skills inventory
│
├── nixos/                    # NixOS Flakes & Home Manager Declarative Configurations
│   ├── home-manager/         # User environment & dotfiles via Home Manager
│   ├── hosts/                # Host-specific hardware and system configurations
│   ├── modules/              # Reusable NixOS system modules
│   ├── overlays/             # Custom nixpkgs overlays
│   ├── pkgs/                 # Custom Nix packages
│   ├── themes/               # Theming configuration
│   ├── flake.nix             # Nix Flake definition
│   └── README.md             # NixOS deployment & usage instructions
│
├── SKILLS.md                 # Installed skills across ADEs
├── AGENT-AGNOSTIC-SKILLS.md  # Shared skills by workflow
└── README.md                 # Root documentation
```

---

## 🚀 Quick Navigation

### 🔷 [Arch Linux Reproducible Hyprland Build (`arch/`)](arch/README.md)
Transforms a fresh, minimal barebone Arch Linux TTY installation into this exact, fully configured Hyprland desktop environment.

**Highlights:**
- **1-Line TTY Cloud Bootstrap**: Run directly from a fresh minimal Arch TTY via `curl | bash` (binds `/dev/tty` for interactive prompts and `sudo`/`su` password entry along the way).
- **Automatic Verbose Mode & Error Diagnostics**: Runs with live command tracing (`set -x`), streams full output to `/tmp/arch-hypr-install-<timestamp>.log`, and uses an `ERR` trap to display the exact failing function, line number, exit code, and command on any error.
- **Interactive Setup Wizard**: Prompts for target username (creates user & configures `wheel` sudo access if needed), GPU drivers (Intel/AMD/NVIDIA/VM), SDDM & GRUB themes, and optional feature bundles.
- **System Optimizations Included**: Tunes `/etc/pacman.conf` (`Color`, `ParallelDownloads = 5`), configures `zram-generator` compressed RAM swap (`lz4`), initializes `rustup default stable`, and sets GTK 2/3/4 dark mode (`Manhattan` + `Luv-Folders-Dark` + `Qogirr-Dark`).
- **Compositor & Bar**: Hyprland + Waybar + Rofi (`cliphist` clipboard history, power profile switcher, network, bluetooth, screenshots) + Mako + Hyprlock + Wlogout + Wallpapers (`~/Pictures/wallpapers`).
- **Shell, Editor & TUI**: Zsh (`Oh-My-Zsh`), Neovim (`Kickstart Neovim` modular config), Yazi, Btop, Cava, Fastfetch, Zathura.
- **Media, Gaming & Virtualization**: PipeWire + EasyEffects + MPV + MPD/ncmpcpp + Spotify/Spicetify (`/opt/spotify` permissions pre-configured) + QEMU/KVM/Virt-Manager.
- **Boot & Login Aesthetics**: SDDM (`corners` Catppuccin Mocha & `astronaut` themes) + Elegant GRUB2 theme (`Elegant-wave-window-right-dark`).
- **Clean-Slate Rollback (`restore.sh`)**: Restore pre-install snapshots or reset the system back to a clean minimal Arch TTY slate (also logged to `/tmp/arch-hypr-restore-<timestamp>.log`).

**1-Command Install from Fresh Arch TTY:**
```bash
curl -fsSL https://raw.githubusercontent.com/manuja-me/Linux-Configs/main/arch/bootstrap.sh | bash
```

**Or Manual Clone & Install:**
```bash
git clone https://github.com/manuja-me/Linux-Configs.git ~/nixos-config
cd ~/nixos-config/arch
./install.sh
```

**Rollback / Reset to Clean Arch Slate:**
```bash
~/nixos-config/arch/restore.sh
```

**Sync Live Machine Tweaks Back to Repo:**
```bash
~/nixos-config/arch/sync-from-live.sh
```

👉 See the [Arch Linux Rice Guide](arch/README.md) for the full execution order, keybindings, [🔐 Post-Install Manual Setup (SSH Keys, Git & Sensitive Credentials)](arch/README.md#-post-install-manual-setup-ssh-keys-git--sensitive-credentials), and [🧠 Complete Antigravity Skills & Plugins Inventory](arch/README.md#-complete-antigravity-skills--plugins-inventory).

---

### 🛡️ [GRUB Bootloader Recovery (`arch/boot-recovery/`)](arch/boot-recovery/recover-boot.sh)
Emergency EFI/GRUB recovery script for UEFI dual-boot setups (Arch + Windows NVMe partitions). Run from an Arch live USB to mount partitions via UUID, chroot, restore initramfs, re-install GRUB with os-prober, and configure `efibootmgr` boot order.

---

### 🤖 [Google Antigravity Setup & Skills Inventory (`arch/setup-antigravity.sh`)](arch/README.md#-complete-antigravity-skills--plugins-inventory)
1-click environment setup replicating the Google Antigravity developer workspace, including `claude-mem` MCP & lifecycle hooks, `headroom` context compression layer, `task-observer` continuous learning skill, `specify-cli`, and all custom skills + plugins backed up in `arch/dotfiles/antigravity/`.

**Full Antigravity environment setup:**
```bash
cd ~/nixos-config/arch
./setup-antigravity.sh
```

**Install or update all Antigravity skills & plugins in one go:**
```bash
~/nixos-config/arch/setup-skills.sh
```
See the [full installed skills inventory](SKILLS.md) or the [agent-agnostic skills list](AGENT-AGNOSTIC-SKILLS.md). The [Antigravity skill guide](arch/SKILLS.md) documents its installer, triggers, licenses, and upstream sources.

---

### ❄️ [NixOS Configurations (`nixos/`)](nixos/README.md)
Declarative NixOS setup using modern Flakes and Home Manager.

**To rebuild on NixOS:**
```bash
cd nixos
sudo nixos-rebuild switch --flake .#default
```

👉 See the [NixOS Guide](nixos/README.md) for full instructions and module references.

---

## 📜 License
Personal system configurations provided as-is for reference and deployment. Individual themes, fonts, and utilities retain their respective creators' licenses.
