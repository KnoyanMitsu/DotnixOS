# ==============================================================================
# DAFTAR APLIKASI
#
# Mau nambah aplikasi? Tinggal tambahkan namanya di dalam list di bawah,
# lalu jalankan: sudo nixos-rebuild switch --flake path:/etc/nixos#mac   (di Mac)
#                sudo nixos-rebuild switch --flake path:/etc/nixos#msi   (di MSI)
#
# Cari nama paket di: https://search.nixos.org/packages
# ==============================================================================
{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    # --- Editor & terminal ---
    vim
    kitty
    
    # --- Music ---
    clementine   
    
    # --- Production ---
    photocraft
    #figcraft
    wordcraft
    gridcraft
    
    # --- CLI & utilitas ---
    bat
    eza
    fastfetch
    btop
    starship
    tldr
    git
    dex
    wget
    aria2
    fuzzel
    wl-clipboard
    cliphist
    gnome-keyring
    efibootmgr
    # --- Aplikasi ---
    telegram-desktop
    discord
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    zapfast
    (olympus.override {
    	celesteWrapper = "steam-run";
    })
    # --- Gaming ---
    vulkan-tools
  ];
  programs.kdeconnect.enable = true;
  programs.steam.enable = true;
}
