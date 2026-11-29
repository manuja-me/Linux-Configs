{ config, pkgs, variables, ... }:

{
  # Let Home Manager install and manage itself
  programs.home-manager.enable = true;

  # Home Manager needs a bit of information about you and the paths it should manage
  home.username = variables.username;
  home.homeDirectory = "/home/${variables.username}";

  # Import programs and themes
  imports = [
    ./programs/default.nix
    ./themes/default.nix
    ./home.nix
  ];

  # Ensure JetBrainsMono Nerd Font is installed
  fonts.fontconfig.enable = true;

  # Add the file manager script to PATH
  home.file.".local/bin/file-manager" = {
    source = ./bin/file-manager.sh;
    executable = true;
  };
  
  home.sessionPath = [
    "$HOME/.local/bin"
  ];
}