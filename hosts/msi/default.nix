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

  networking.hostName = "msi";

  # --- CPU ---
  # Hardware config sudah memasang kvm-intel + microcode Intel.
  # Kalau ternyata mesinnya AMD, ganti di hardware-configuration.nix:
  #   boot.kernelModules = [ "kvm-amd" ];
  #   hardware.cpu.amd.updateMicrocode = true;

  # --- Opsional: manajemen daya/thermal khas laptop Intel ---
  # services.thermald.enable = true;
  # services.power-profiles-daemon.enable = true;
  # powerManagement.enable = true;

  # --- Opsional: kalau MSI punya GPU NVIDIA ---
  # hardware.graphics.enable = true;
  # services.xserver.videoDrivers = [ "nvidia" ];
  # hardware.nvidia = {
  #   modesetting.enable = true;
  #   open = false;          # true untuk GPU Turing ke atas
  #   package = config.boot.kernelPackages.nvidiaPackages.stable;
  # };
}
