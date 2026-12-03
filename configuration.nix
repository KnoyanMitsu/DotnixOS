# ==============================================================================
# Konfigurasi utama NixOS
#
# File ini sengaja dibiarkan pendek. Semua isi dipindah ke folder ./modules
# supaya gampang dicari tanpa scroll:
#
#   modules/core.nix      -> boot, network, timezone, locale, nix settings
#   modules/users.nix     -> akun user
#   modules/packages.nix  -> DAFTAR APLIKASI (tambah app di sini)
#   modules/desktop.nix   -> umbriel, noctalia, luciole, uwsm, greeter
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
  imports = [
    ./modules/core.nix
    ./modules/users.nix
    ./modules/packages.nix
    ./modules/desktop.nix

    # Module dari flake input
    inputs.umbriel.nixosModules.default
    inputs.noctalia.nixosModules.default
    inputs.noctalia-greeter.nixosModules.default
    inputs.luciole.nixosModules.default
  ];
}
