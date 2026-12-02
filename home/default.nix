# ==============================================================================
# Home Manager: konfigurasi user (dotfiles)
#
# File dotfile aslinya ada di ./files dan di-symlink ke ~/.config oleh
# Home Manager. Edit file di ./files, lalu rebuild.
# ==============================================================================
{ ... }:

{
  imports = [
    ./kitty.nix
    ./fish.nix
    ./fastfetch.nix
    ./btop.nix
    ./fuzzel.nix
    ./starship.nix
    ./umbriel.nix
  ];

  home.username = "kupyadoel";
  home.homeDirectory = "/home/kupyadoel";
  home.stateVersion = "26.05";
}
