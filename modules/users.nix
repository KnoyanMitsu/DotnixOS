# ==============================================================================
# Akun user
#
# Catatan: `uid` sengaja TIDAK ditulis. UID user yang sudah ada (1001) akan
# dipertahankan. Kalau dipaksa uid = 1000, NixOS bisa mengubah kepemilikan
# file di /home saat rebuild.
# ==============================================================================
{ pkgs, ... }:

{
  users.users."kupyadoel" = {
    isNormalUser = true;
    description = "Kupyadoel";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [ ];
  };
}
