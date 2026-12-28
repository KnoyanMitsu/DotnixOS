{ lib, ... }:
{
  boot.lanzaboote.enable = lib.mkForce false;
  boot.loader.systemd-boot.enable = lib.mkForce false;

  boot.loader.grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    efiInstallAsRemovable = true;
    useOSProber = true;
  };

  boot.loader.efi = {
    canTouchEfiVariables = false;
    efiSysMountPoint = "/boot";
  };
  boot.loader.grub.extraEntries = ''
  menuentry "macOS (OpenCore)" {
    insmod part_gpt
    insmod fat
    search --no-floppy --fs-uuid --set=root 67E3-17ED
    chainloader /EFI/OC/OpenCore.efi
  }
 '';

  boot.kernelParams = [ "loglevel=7" "systemd.show_status=true" ];
}
