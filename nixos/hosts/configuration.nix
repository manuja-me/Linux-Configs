{ config, pkgs, lib, ... }: 

let
  variables = import ./../variables.nix;
in
{
  # Machine-specific config is imported by flake.nix based on machineType

  # Basic system settings 
  networking.hostName = variables.hostname; # Using the hostname from variables
  networking.networkmanager.enable = true; 

  # Time settings 
  time.timeZone = variables.timezone or "America/New_York"; 

  # Package management 
  environment.systemPackages = with pkgs; [ 
    vim 
    git 
    firefox 

    # Theming packages
    gruvbox-dark-gtk
    papirus-icon-theme
    adwaita-qt
    adwaita-icon-theme
    qt5.qtwayland
    qt6.qtwayland
    libsForQt5.qtstyleplugins

    # Thunar and related packages
    xfce.thunar
    xfce.thunar-archive-plugin
    xfce.thunar-volman
    xfce.tumbler # For thumbnails
    ffmpegthumbnailer # For video thumbnails
    gvfs # For trash, mtp, etc.

    # Tools for scripts
    pamixer           # Volume control
    brightnessctl     # Brightness control
    libnotify         # For notify-send
    acpi              # For battery information

    # Network monitoring tools
    iw
    wireless-tools
    bc
    jq
  ]; 

  # Enable services 
  services.openssh.enable = true; 
  services.nginx.enable = true; 

  # Enable Thunar services
  services.gvfs.enable = true; # Mount, trash, and other functionalities
  services.tumbler.enable = true; # Thumbnail support

  # Set zsh as default shell system-wide
  programs.zsh = {
    enable = true;
    ohMyZsh = {
      enable = true;
      theme = "robbyrussell";
    };
  };

  # Make zsh the default shell
  users.defaultUserShell = pkgs.zsh;

  # User configuration with zsh as shell
  users.users.${variables.username} = { # Using the username from variables
    isNormalUser = true; 
    extraGroups = [ "wheel" "networkmanager" ]; 
    shell = pkgs.zsh;
  }; 

  # Allow unfree packages system-wide
  nixpkgs.config.allowUnfree = true;
  
  # Enable 32-bit support for system packages
  hardware.graphics = {
    enable = true;
    enable32Bit = true;  # Support for 32-bit applications (like Steam)
    extraPackages32 = with pkgs.pkgsi686Linux; [
      libva
      intel-vaapi-driver
      libva-vdpau-driver
      libvdpau
    ];
  };

  # System fonts
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-emoji
  ];

  # Default font configuration
  fonts.fontconfig = {
    defaultFonts = {
      monospace = [ "JetBrainsMono Nerd Font" ];
      sansSerif = [ "Noto Sans" ];
      serif = [ "Noto Serif" ];
    };
  };

  # Configure keyboard to swap Escape and Caps Lock
  services.xserver.xkb.options = "caps:swapescape";
  
  # Ensure this setting also applies to console
  console.useXkbConfig = true;
  
  # Apply the same configuration to Wayland via libinput
  services.libinput.enable = true;

  # For Sway/Wayland specific configuration
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraOptions = [];
    extraSessionCommands = ''
      # Apply keyboard remapping in Wayland
      export XKB_DEFAULT_OPTIONS=caps:swapescape
    '';
  };

  # System-wide GTK and Qt theme configuration
  environment.variables = {
    # GTK theme variables
    GTK_THEME = variables.theme.name;
    
    # Qt theme variables
    QT_QPA_PLATFORMTHEME = "gtk3";
    QT_STYLE_OVERRIDE = "adwaita-dark";
  };

  # Allow users to control brightness without sudo
  hardware.brillo.enable = true;
  users.groups.video.members = [ variables.username ];
  services.acpid.enable = true;

  # Ensure services for power management are started
  services.upower.enable = true;
  powerManagement.enable = true;

  # Enable Thorium browser (when available)
  # NOTE: thorium-browser is not currently available in the flake inputs
  # Uncomment when thorium-browser flake is added:
  # programs.thorium-browser = {
  #   enable = true;
  #   defaultBrowser = variables.thorium.defaultBrowser or true;
  #   commandLineArgs = variables.thorium.commandLineArgs or [
  #     "--enable-features=UseOzonePlatform"
  #     "--ozone-platform=wayland"
  #     "--enable-gpu-rasterization"
  #     "--enable-zero-copy"
  #   ];
  #   enableWideVine = variables.thorium.enableWideVine or false;
  # };

  # Wayland support for Thorium and other browsers
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # System options 
  system.stateVersion = "22.05"; 

  # Boot loader is configured in hosts/default.nix via variables.boot
  # Ensure Plymouth is disabled (often used with systemd-boot)
  boot.plymouth.enable = false;
}