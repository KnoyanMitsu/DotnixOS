# ==============================================================================
# Host: MSI
#
# Hardware diambil dari hardware-configuration.nix hasil generate di mesin MSI
# (root ext4, /home ext4, /mnt/data NTFS, kvm-intel).
#
# Catatan: konfigurasi ini BELUM pernah diuji dari mesin Mac. Kalau nanti ada
# yang kurang (Wi-Fi, GPU, dsb.), tambahkan di sini — bukan di modules/core.nix.
# ==============================================================================
{ ... }:

{
  imports = [ ./hardware-configuration.nix ];
  #Devilun. "N" for MSI UwU
  networking.hostName = "devilun";

  # --- CPU ---
  # Hardware config sudah memasang kvm-intel + microcode Intel.
  # Kalau ternyata mesinnya AMD, ganti di hardware-configuration.nix:
  #   boot.kernelModules = [ "kvm-amd" ];
  #   hardware.cpu.amd.updateMicrocode = true;

  # --- Optional: if intel uncomment this ---
  services.thermald.enable = true;
  services.power-profiles-daemon.enable = true;
  powerManagement.enable = true;

  # --- Optional: if you want use nouveau+nvk command this (default is comment i like nouveau) ---
  # hardware.graphics.enable = true;
  # services.xserver.videoDrivers = [ "nvidia" ];
  # hardware.nvidia = {
  #   modesetting.enable = true;
  #   open = false;          # true for up to Turing (check your codename nvidia)
  #   package = config.boot.kernelPackages.nvidiaPackages.stable;
  # };
}
