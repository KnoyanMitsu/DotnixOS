# ==============================================================================
# Pengaturan dasar sistem: jaringan, waktu, locale, Nix, keyring, polkit
#
# Konfigurasi boot ada di hosts/<nama>/boot.nix.
# ==============================================================================
{ pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_latest;

<<<<<<< HEAD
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
 

=======
>>>>>>> 92e02fc (UPdate lupa password dan ganti url)
  # --- Polkit ---
  security.polkit.enable = true;

  # --- GTK ---
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "*";
  };
  programs.dconf.enable = true;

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
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      # Core C/C++ & GLib
      stdenv.cc.cc
      zlib
      glib
      expat
      dbus

      # GTK & Rendering Stack (wajib untuk Flutter Linux)
      gtk3
      gdk-pixbuf
      cairo
      pango
      harfbuzz
      atk
      at-spi2-atk
      libepoxy
      fontconfig
      freetype

      # Graphics, Wayland & X11
      wayland
      wayland-protocols
      libxkbcommon
      libdrm
      mesa
      libGL
      xorg.libX11
      xorg.libXcomposite
      xorg.libXdamage
      xorg.libXext
      xorg.libXfixes
      xorg.libXrandr
      xorg.libxcb
      xorg.libXcursor
      xorg.libXi
      xorg.libXinerama
    ];
  };
  users.defaultUserShell = pkgs.fish;

  # Jangan diubah setelah instalasi awal.
  system.stateVersion = "26.05";

  # --- Printer ---
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      gutenprint
      cups-brother-dcpt310
    ];
  };

  # --- Display manager ---
  services.displayManager.noctalia-greeter.enable = true;
}
