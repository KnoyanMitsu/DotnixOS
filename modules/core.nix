# ==============================================================================
# Pengaturan dasar sistem: boot, jaringan, waktu, locale, Nix
# ==============================================================================
{ pkgs, lib, ... }:

{
  # --- Boot ---
  # Setting khas mesin (hostName, applesmc, apfs, mbpfan, dll.) ada di
  # hosts/<nama>/default.nix, bukan di sini.
  #
  # Lanzaboote (v1.2.0+) menggantikan modul systemd-boot: dia memakai
  # boot.loader.external dan memasang system.build.installBootLoader sendiri.
  # Jadi systemd-boot HARUS dimatikan, kalau tidak dua-duanya mendefinisikan
  # installBootLoader dan muncul error "defined multiple times".
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.lanzaboote = {
       enable = true;
       pkiBundle = "/var/lib/sbctl";
  };
  
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    #package = pkgs.bluezFull; # includes extra plugins/tools if needed on your channel
    settings = {
      General = {
        Experimental = true;
      };
    };
    # If a PS3 controller drops or asks for a PIN on older stacks, test:
     input.General.ClassicBondedOnly = false;
  };
 

  # --- Polkit ---
  security.polkit.enable = true;
  
  # --- Keyring ---

  services.gnome.gnome-keyring.enable = true;
  services.dbus.packages = [ pkgs.gnome-keyring pkgs.gcr_4 ];
  security.pam.services.login.enableGnomeKeyring = true;
  security.pam.services.greetd.enableGnomeKeyring = true;
 
  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "polkit-gnome-authentication-agent-1";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };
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

  # --- Printer ---

  services.printing = {
    enable = true;
    drivers = with pkgs; [
      gutenprint
      cups-brother-dcpt310
      # Add vendor packages like brlaser or hplip if needed
    ];
  };

}
