{ ... }:

{
  imports = [
    ./alacritty/default.nix
    ./mako/default.nix
    ./neovim/default.nix
    ./sway/default.nix
    ./thunar/default.nix
    ./waybar/default.nix
    ./zsh/default.nix
    # Uncomment when thorium-browser is available:
    # ./thorium/default.nix
  ];
}
