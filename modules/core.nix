# ==============================================================================
# Pengaturan dasar sistem: boot, jaringan, waktu, locale, Nix
# ==============================================================================
{ pkgs, ... }:

{
  # --- Boot ---
  # Setting khas mesin (hostName, applesmc, apfs, mbpfan, dll.) ada di
  # hosts/<nama>/default.nix, bukan di sini.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # --- Jaringan ---
  networking.networkmanager.enable = true;
  services.openssh.enable = true;

  # --- Waktu & bahasa ---
  time.timeZone = "Asia/Jakarta";
  i18n.defaultLocale = "en_US.UTF-8";

  # --- Keyboard (X11) ---
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  # --- Nix ---
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  nixpkgs.config.allowUnfree = true;

  # --- Shell & kompatibilitas binary ---
  programs.fish.enable = true;
  programs.nix-ld.enable = true;
  users.defaultUserShell = pkgs.fish;

  # Jangan diubah setelah instalasi awal.
  system.stateVersion = "26.05";
}
