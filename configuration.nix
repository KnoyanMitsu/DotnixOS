# ==============================================================================
# Konfigurasi utama NixOS
#
# File ini sengaja dibiarkan pendek. Semua isi dipindah ke folder ./modules
# supaya gampang dicari tanpa scroll:
#
#   modules/core.nix      -> network, keyring, locale, Nix (boot ada di hosts/<host>/boot.nix)
#   modules/users.nix     -> akun user
#   modules/packages.nix  -> DAFTAR APLIKASI + layanan (tambah app di sini)
#   modules/flutter.nix   -> Flutter + Android SDK (dipisah biar rapi)
#   modules/myabsent.nix  -> Go, Python face-reg, PostgreSQL (project MyAbsent)
#   modules/desktop.nix   -> umbriel, noctalia, luciole, uwsm, greeter (nonaktif)
#
# Yang berbeda antar mesin TIDAK ditulis di sini, tapi di:
#
#   hosts/mac/            -> hardware MacBook + applesmc/mbpfan/apfs
#   hosts/msi/            -> hardware MSI
#
# Konfigurasi user (dotfiles) ada di ./home.
# ==============================================================================
{ inputs, ... }:

{
   zramSwap = {
    enable = true;
    algorithm = "zstd"; # "zstd" compresses better; "lz4" is slightly faster
    memoryPercent = 300; # Max uncompressed size as % of RAM (default: 50)
    memoryMax = 16 * 1024 * 1024 * 1024;
    priority = 100;     # Higher number = used before disk swap
  };

  # Recommended to prevent system freezes when compressed RAM fills up
  systemd.oomd.enable = true;

  imports = [
    ./modules/core.nix
    ./modules/users.nix
    ./modules/packages.nix
    ./modules/flutter.nix
    ./modules/myabsent.nix
    # ./modules/desktop.nix

    # Module dari flake input
    inputs.lanzaboote.nixosModules.lanzaboote
    inputs.umbriel.nixosModules.default
    inputs.noctalia.nixosModules.default
    inputs.noctalia-greeter.nixosModules.default
    inputs.luciole.nixosModules.default
  ];
}
