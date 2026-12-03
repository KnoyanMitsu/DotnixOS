# ==============================================================================
# Host: Mac (MacBookPro12,1 — Intel Broadwell)
#
# Semua yang khas Apple ada di sini. Jangan taruh di modules/core.nix supaya
# mesin MSI tidak ikut kena driver/firmware Apple.
# ==============================================================================
{ ... }:

{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "mac";

  # --- Driver & firmware Apple ---
  # applesmc = sensor suhu/kipas Apple SMC, coretemp = sensor suhu CPU Intel.
  boot.kernelModules = [ "applesmc" "coretemp" ];

  # Partisi macOS memakai APFS (mount manual di /home/kupyadoel/a).
  boot.supportedFilesystems.apfs = true;

  # Kontrol kipas MacBook lewat mbpfan.
  services.mbpfan.enable = true;

  # --- Opsional, biasanya aman untuk MacBook ---
  # powerManagement.enable = true;
  # services.upower.enable = true;
}
