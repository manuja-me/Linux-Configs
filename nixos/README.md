# NixOS Configuration with Flakes and Home Manager

<!-- Interactive Header: Badges & Table of Contents -->
[![NixOS](https://img.shields.io/badge/NixOS-config--enabled-brightgreen)](https://nixos.org)
[![Flakes](https://img.shields.io/badge/Flakes-enabled-blue)](https://nixos.wiki/wiki/Flakes)
[![NixOS Unstable](https://img.shields.io/badge/NixOS-unstable-orange)](https://nixos.org)

**Table of Contents**
- [Overview](#overview)
- [Manual Installation on a Fresh NixOS System](#manual-installation-on-a-fresh-nixos-system)
- [Core Files](#core-files)
- [System Configuration](#system-configuration)
- [User Environment](#user-environment)
- [Keyboard Shortcuts and Aliases](#keyboard-shortcuts-and-aliases)
- [Directory Structure](#directory-structure)
- [Contributing](#contributing)

## Overview

This repository contains a modular NixOS configuration using flakes and Home Manager, designed to provide a reproducible and customizable system environment with a focus on consistency and organization.

> **✅ Configuration Status:** This configuration has been recently reviewed and all critical errors have been fixed. See [ACCURACY_SUMMARY.md](ACCURACY_SUMMARY.md) for details. The configuration now builds successfully and follows NixOS best practices.

## Manual Installation on a Fresh NixOS System

### Prerequisites

- A minimal NixOS installation (can be from a live USB)
- Internet connection
- Basic knowledge of command line usage

### Step-by-Step Installation

1. **First Boot and Initial Setup**

   After installing minimal NixOS and booting into it for the first time, you'll need to enable flakes since they aren't enabled by default:

   ```bash
   # Open your initial system configuration
   sudo nano /etc/nixos/configuration.nix
   ```

   Add these lines to your configuration file:
   ```nix
   { pkgs, ... }: {
     # Your existing config...
     
     # Enable flakes and nix commands
     nix.settings.experimental-features = [ "nix-command" "flakes" ];
     
     # Install essential tools
     environment.systemPackages = with pkgs; [
       git
       curl
       wget
       vim
     ];
   }
   ```

   Save the file (Ctrl+O, Enter, then Ctrl+X) and apply the changes:
   ```bash
   sudo nixos-rebuild switch
   ```

2. **Clone the Configuration Repository**

   Create a directory for the configuration and clone the repository:

   ```bash
   mkdir -p ~/nixos-setup
   cd ~/nixos-setup
   git clone https://github.com/manuja-me/nixos-config.git
   cd nixos-config/nixos
   ```

3. **Customize the Configuration**

   Before applying the configuration, you should customize it for your system:

   ```bash
   # Edit the variables file to set your username, hostname, etc.
   nano variables.nix
   ```

   Review and modify hardware-specific configuration:
   ```bash
   # For laptop installation
   nano hosts/machine-specific/laptop.nix
   
   # For desktop installation
   nano hosts/machine-specific/desktop.nix
   
   # For virtual machine installation
   nano hosts/machine-specific/vm.nix
   ```

4. **Make the Directory Available to NixOS**

   Create a symlink to make the `nixos/` flake directory accessible to the NixOS system:

   ```bash
   sudo ln -sf "$PWD" /etc/nixos/nixos-config
   ```

5. **Install / Run Home Manager**

   Apply Home Manager using `nix shell` (or install `home-manager` into your profile):

   ```bash
   nix shell nixpkgs#home-manager --command home-manager switch --flake /etc/nixos/nixos-config#default
   ```

6. **Apply System Configuration**

   Apply the NixOS system configuration:

   ```bash
   # Apply the system configuration
   sudo nixos-rebuild switch --flake /etc/nixos/nixos-config#default
   ```

7. **Apply User Configuration**

   Now apply the Home Manager configuration for your user environment:

   ```bash
   # Apply the user-level configuration
   home-manager switch --flake /etc/nixos/nixos-config#default
   ```

8. **Reboot to Complete Installation**

   ```bash
   sudo reboot
   ```

### Troubleshooting Common Issues

1. **"error: flake 'path:/etc/nixos/nixos-config' does not exist"**
   - Ensure the symlink was created correctly: `ls -la /etc/nixos/nixos-config`
   - Try using the absolute path instead: `sudo nixos-rebuild switch --flake /home/yourusername/nixos-setup/nixos-config/nixos#default`

2. **"error: attribute 'defaultPackage' missing"**
   - Try installing home-manager with: 
     ```bash
     nix shell nixpkgs#home-manager --command home-manager switch --flake /etc/nixos/nixos-config#default
     ```

3. **Hardware detection issues**
   - Run `lspci` and `lsusb` to identify your hardware
   - Modify the appropriate file in `hosts/machine-specific/` to support your hardware

### Updating Your System

Once installed, updating your system is straightforward:

```bash
# Update flake inputs to latest versions
cd /etc/nixos/nixos-config
nix flake update

# Apply system updates
sudo nixos-rebuild switch --flake .#default

# Apply user environment updates
home-manager switch --flake .#default
```

### System Recovery

If something goes wrong, you can roll back to a previous generation:

```bash
# List generations
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system

# Roll back to previous generation
sudo nixos-rebuild switch --rollback
```

## Core Files

- **flake.nix**: The central entry point of the configuration.
  - Declares external dependencies (nixpkgs, home-manager)
  - Defines system configurations (NixOS) and user configurations (Home Manager)
  - Links all configuration modules together into cohesive outputs

- **flake.lock**: Auto-generated file that pins exact versions of all dependencies for reproducible builds.

- **variables.nix**: Contains shared variables used across configurations (usernames, hostnames, paths, theme settings, etc.).

## System Configuration (`hosts/`)

- **default.nix**: Base system configuration imported by flake.nix (also imports `configuration.nix`).
  - Sets up fundamental system properties (networking, firewall, SSH, base user, core packages)
  - Configures the bootloader (GRUB or systemd-boot) from `variables.nix`

- **configuration.nix**: Main NixOS configuration (machine-specific configs are imported by `flake.nix` based on `machineType`).
  - Defines global system packages, theming, fonts, and graphics
  - Configures system-wide services (SSH, nginx, gvfs, tumbler, zsh, etc.)

- **machine-specific/**: Hardware-specific configurations.
  - **laptop.nix**: Settings for laptop hardware (power management, touchpad, etc.)
  - **desktop.nix**: Optimized for desktop hardware with GPU support
  - **vm.nix**: Minimized configuration for virtual machines

## User Environment (`home-manager/`)

- **default.nix**: Primary Home Manager configuration.
  - Sets up the user environment basics
  - Imports and combines program and theme configurations

### Programs (`home-manager/programs/`)

- **default.nix**: Aggregates program-specific configurations (`alacritty`, `mako`, `neovim`, `sway`, `thunar`, `waybar`, `zsh`).

- **sway/**: Window manager configuration.
  - **default.nix**: Integration with Home Manager
  - **config**: Raw Sway reference configuration (template)

- **waybar/**: Status bar configuration.
  - **default.nix**: Waybar layout, styling, and `custom/network-speed` integration

- **neovim/**: Editor configuration with LazyVim-like setup.
  - **default.nix**: Neovim setup with LSP support and GitHub Copilot

- **alacritty/**: Terminal emulator configuration.
  - **default.nix**: Terminal configuration with Gruvbox theming

- **mako/**, **thunar/**, **zsh/**, **thorium/**: Notification daemon, file manager, shell, and optional browser configs.

### Theming (`home-manager/themes/` and `themes/`)

- **themes/gruvbox.nix**: Centralized Gruvbox color scheme definitions.
  - Used across all applications for consistent theming

- **home-manager/themes/default.nix**: Theme module entry point.

- **home-manager/themes/colors.nix**: Theme mapping for Home Manager.
  - References the centralized color scheme

## External Applications

- **thorium-browser** *(optional, currently disabled in `flake.nix`)*: External flake for Thorium Browser; Firefox is used as the active fallback until a `../thorium-browser` flake is provided.

## Custom Extensions

- **modules/**: Custom NixOS modules for specialized functionality.
  - **default.nix**: Entry point for modules
  - **system/default.nix**: System-specific module implementations
  - **browsers/thorium.nix**: Optional Thorium browser NixOS module (with Firefox fallback)

- **overlays/**: Custom package modifications (`overlays/default.nix`).

- **pkgs/**: Custom package definitions (`pkgs/default.nix`).

## System Features

- **Window Management**: Sway (Wayland-based tiling window manager)
- **Terminal**: Alacritty with JetBrainsMono Nerd Font (12pt)
- **Status Bar**: Waybar with custom styling
- **Text Editor**: Neovim with LazyVim-like keybindings and LSP support
- **File Browser**: Yazi terminal file manager & Thunar GUI file manager
- **Web Browser**: Firefox (with optional Thorium Browser support commented in `flake.nix`)
- **Theme**: Gruvbox Dark with consistent application across all programs
- **Display**: Configured for 1920x1080 @ 144Hz

## Keyboard Shortcuts and Aliases

### Sway Window Manager Keybindings

| Keybinding                   | Action                                           |
|------------------------------|--------------------------------------------------|
| Mod+Return                   | Open terminal (`alacritty`)                      |
| Mod+d                        | Open application launcher (`wofi`)               |
| Mod+Shift+e                  | Exit Sway (`swaynag` confirmation)               |
| Mod+l                        | Lock screen (`swaylock`)                         |
| Mod+Shift+s                  | Take area screenshot to clipboard (`grim`+`slurp`)|
| Mod+Shift+f                  | Open GUI file manager (`thunar`)                 |
| Mod+e                        | Open terminal file manager (`yazi`)              |
| Mod+Shift+w                  | Open browser (`firefox`)                         |
| Mod+Left/Right/Up/Down       | Focus window in direction                        |
| Mod+Shift+Left/Right/Up/Down | Move window in direction                         |
| Mod+1-9                      | Switch to workspace 1-9                          |
| Mod+Shift+1-9                | Move window to workspace 1-9                     |
| Mod+f                        | Toggle fullscreen for focused window             |
| Mod+v                        | Split containers vertically                      |
| Mod+b                        | Split containers horizontally                    |
| Mod+r                        | Enter resize mode                                |
| Mod+Space                    | Toggle between tiling/floating                   |
| Mod+Shift+Space              | Toggle floating for focused window               |

### ZSH Aliases and Shortcuts

| Alias/Shortcut    | Command/Action                                                         |
|-------------------|------------------------------------------------------------------------|
| `ll`              | `ls -la` (List all files in long format)                               |
| `la`              | `ls -a` (List all files including hidden)                              |
| `l`               | `ls -CF` (List files in columns)                                       |
| `..` / `...`      | `cd ..` / `cd ../..`                                                   |
| `nrb`             | `system-update switch` (Rebuild and switch system with notification)   |
| `nrbt`            | `sudo nixos-rebuild test --flake .#default`                            |
| `nrbb`            | `system-update boot` (Rebuild boot entry with notification)            |
| `hms`             | `system-update home` (Switch Home Manager with notification)           |
| `nfu`             | `nix flake update`                                                     |
| `nixclean`        | `sudo nix-collect-garbage -d && nix-collect-garbage -d`                |
| `nixupgrade`      | `system-update full` (Flake update + NixOS + Home Manager)             |
| `nixupgrade-reboot` | `system-update full reboot`                                          |
| `fm` / `gfm`      | `yazi` / `thunar`                                                      |
| `g`, `ga`, `gc`, `gco`, `gp`, `gl`, `gst` | Common Git shortcuts                           |

## Directory Structure

```
nixos/
├── flake.nix                  # Main entry point
├── flake.lock                 # Pinned dependencies
├── variables.nix              # Global variables
├── configuration.nix          # Example NixOS config (reference only)
├── home.nix                   # Example Home Manager config (reference only)
├── update-unstable.sh         # Flake update helper script
├── README.md
├── CONFIGURATION_REVIEW.md
├── ACCURACY_SUMMARY.md
├── hosts/                     # System configuration
│   ├── default.nix
│   ├── configuration.nix
│   └── machine-specific/
│       ├── laptop.nix
│       ├── desktop.nix
│       └── vm.nix
├── home-manager/              # User environment
│   ├── default.nix
│   ├── home.nix               # Home Manager configuration
│   ├── bin/
│   │   └── file-manager.sh
│   ├── scripts/               # Helper scripts (battery, brightness, network, update, volume)
│   ├── programs/              # Program configurations
│   │   ├── default.nix
│   │   ├── alacritty/
│   │   ├── mako/
│   │   ├── neovim/
│   │   ├── sway/
│   │   ├── thorium/
│   │   ├── thunar/
│   │   ├── waybar/
│   │   └── zsh/
│   └── themes/                # Theme configurations
│       ├── default.nix
│       └── colors.nix
├── themes/                    # Global theme definitions
│   └── gruvbox.nix            # Centralized color scheme
├── modules/                   # Custom NixOS modules
│   ├── default.nix
│   ├── browsers/thorium.nix
│   └── system/default.nix
├── overlays/                  # Package modifications
│   └── default.nix
└── pkgs/                      # Custom packages
    └── default.nix
```

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests to improve this configuration.
