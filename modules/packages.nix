# ==============================================================================
# DAFTAR APLIKASI
#
# Mau nambah aplikasi? Tinggal tambahkan namanya di dalam list di bawah,
# lalu jalankan: sudo nixos-rebuild switch --flake path:/etc/nixos#mac   (di Mac)
#                sudo nixos-rebuild switch --flake path:/etc/nixos#msi   (di MSI)
#
# Cari nama paket di: https://search.nixos.org/packages
#
# Catatan: Flutter + Android SDK tidak ditulis di sini, tapi di
# modules/flutter.nix supaya daftar aplikasi ini tetap pendek.
# ==============================================================================
{ pkgs, inputs, ... }:

{
  # --- Scanner (Epson + SANE) ---
  hardware.sane = {
    enable = true;
    # Hindari duplikasi perangkat saat memakai sane-airscan.
    disabledDefaultBackends = [ "escl" ];
    extraBackends = with pkgs; [
      sane-airscan # Epson Wi-Fi / EcoTank modern (driverless)
      epkowa # Epson USB lama / seri L standar (L120/L220/L360, dll.)
      (epsonscan2.override { withNonFreePlugins = true; }) # Backend resmi
    ];
  };

  # Aturan udev agar scanner USB terbaca tanpa root.
  services.udev.packages = with pkgs; [
    libmtp
    sane-airscan
    epkowa
  ];

  # Avahi untuk deteksi otomatis scanner lewat Wi-Fi.
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  users.users.kupyadoel.extraGroups = [ "scanner" "lp" ];

  # --- Layanan ---
  # GVfs wajib untuk MTP, Trash, SFTP, dan SMB di Luciole.
  services.gvfs.enable = true;
  services.tailscale.enable = true;

  programs.uwsm = {
    enable = true;
    waylandCompositors = {
      umbriel = {
        prettyName = "Umbriel";
        comment = "Umbriel compositor managed by UWSM";
        binPath = "/run/current-system/sw/bin/umbriel";
      };
    };
  };
  programs.luciole.enable = true;
  programs.kdeconnect.enable = true;
  programs.steam.enable = true;

  environment.systemPackages = with pkgs; [
    # --- Scanner ---
    simple-scan # Aplikasi utama: ringan, cepat, cocok untuk scan harian
    naps2 # Dokumen banyak halaman & fitur OCR
    epsonscan2

    # --- Desktop ---
    noctalia
    noctalia-greeter
    umbriel

    # --- Editor & terminal ---
    vim
    kitty
    nautilus
    libreoffice

    # --- Mediaplayer ---
    clementine
    mpv
    
    # --- Production ---
    photocraft
    wordcraft
    gridcraft
    blender

    # --- CLI & utilitas ---
    glib
    gnupg
    nodejs_latest
    smartmontools
    brightnessctl
    python3
    openssl
    pciutils
    ffmpegthumbnailer
    ntfs3g
    sbctl
    bat
    eza
    fastfetch
    btop
    starship
    tldr
    git
    dex
    wget
    aria2
    fuzzel
    wl-clipboard
    cliphist
    gnome-keyring
    efibootmgr

    # --- Aplikasi ---
    telegram-desktop
    (discord.override {
      unwrappedDiscord = discord.unwrappedDiscord.overrideAttrs (old: {
        nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.jq ];
        postInstall = (old.postInstall or "") + ''
          for app in $out/opt/*/; do
            jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
              "$app/resources/build_info.json" > build_info.json
            install -m444 build_info.json "$app/resources/build_info.json"
          done
        '';
      });
    })
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.apklayer.packages.${pkgs.stdenv.hostPlatform.system}.default
    zapfast
    (olympus.override {
      celesteWrapper = "steam-run";
    })

    # --- Gaming ---
    vulkan-tools
    heroic
    protonplus
    (vscode-with-extensions.override {
      vscodeExtensions = with vscode-extensions; [
        jnoortheen.nix-ide
        ms-python.python
        ms-azuretools.vscode-docker
        ms-vscode-remote.remote-ssh
      ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
        {
          name = "remote-ssh-edit";
          publisher = "ms-vscode-remote";
          version = "0.47.2";
          sha256 = "1hp6gjh4xp2m1xlm1jsdzxw9d8frkiidhph6nvl24d0h8z34w49g";
        }
      ];
    })
    mangohud
  ];

  services.tailscale = {
    # Enable tailscale at startup
    enable = true;

    # If you would like to use a preauthorized key, set
    # authKeyFile = "/run/secrets/tailscale_key";
    # Note: maximum expire time is 90 days
  };

   programs.obs-studio = {
    enable = true;
    package = pkgs.obs-studio.override {
      cudaSupport = true;
    };
    # Opsional: aktifkan dukungan Virtual Camera (butuh kernel module v4l2loopback)
    enableVirtualCamera = true;

    # Opsional: tambahkan plugin yang sering dipakai
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs                 # Wajib/sangat berguna untuk screen capture di Wayland (Niri/wlroots)
      obs-pipewire-audio-capture # Untuk merekam audio per-aplikasi
      obs-vkcapture          # Untuk merekam game Vulkan/OpenGL dengan performa tinggi
    ];
  };
  programs.kdeconnect.enable = true;
  programs.steam.enable = true;
  
}
