{ lib, ... }:

{
  # Lanzaboote (v1.2.0+) menggantikan modul systemd-boot: dia memakai
  # boot.loader.external dan memasang system.build.installBootLoader sendiri.
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.consoleMode = "0";
  boot.loader.timeout = 0;

  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
  };
}
