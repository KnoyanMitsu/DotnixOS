# ==============================================================================
# Flutter + Android SDK
#
# Dipisah dari modules/packages.nix supaya daftar aplikasi di sana tetap
# pendek dan gampang dibaca.
#
# Paket `flutter` dari nixpkgs sudah membawa semua kebutuhan build Linux
# desktop & web (clang, cmake, ninja, pkg-config, GTK3, dll.), jadi tidak
# perlu ditulis satu-satu di sini.
#
# Android SDK di bawah sengaja versi MINIMAL supaya tidak mengunduh
# GB-an data. Yang dipasang hanya:
#   - cmdline-tools + platform-tools (adb, fastboot)
#   - build-tools 36.0.0
#   - platform Android 36
#
# Versi ini cocok dengan Flutter 3.50.x (compileSdk 36, targetSdk 36).
# Kalau nanti `flutter doctor` bilang butuh NDK, emulator, atau platform
# lain, tinggal ubah opsinya di `composeAndroidPackages` di bawah.
#
# Cek setelah rebuild:
#   flutter --version
#   flutter doctor -v
# ==============================================================================
{ pkgs, ... }:

let
  # SDK Android. NDK & emulator dimatikan dulu (default Flutter tidak butuh).
  # Untuk mengaktifkan NDK (misal ada plugin yang butuh native code):
  #   includeNDK = true;
  #   ndkVersions = [ "28.2.13676358" ];   # versi default Flutter 3.50
  # Untuk emulator (ukurannya besar):
  #   includeEmulator = true;
  #   includeSystemImages = true;
  androidComposition = pkgs.androidenv.composeAndroidPackages {
    buildToolsVersions = [ "36.0.0" ];
    platformVersions = [ "34" "35" "36" ];
    includeEmulator = false;
    includeSystemImages = false;
    cmakeVersions = [ "3.22.1" ]; 
    includeNDK = true;
    ndkVersions = [ "28.2.13676358" ]; 
    # Terima semua lisensi SDK, biar `flutter doctor` tidak protes
    # "Some Android licenses not accepted".
    extraLicenses = [
      "android-sdk-license"
      "android-sdk-preview-license"
      "android-googletv-license"
      "android-googlexr-license"
      "android-sdk-arm-dbt-license"
      "google-gdk-license"
      "intel-android-extra-license"
      "intel-android-sysimage-license"
      "microxr-sysimage-license"
      "mips-android-sysimage-license"
    ];
  };

  androidSdk = androidComposition.androidsdk;

  # Flutter mencari Android SDK dari ANDROID_HOME. Env var sistem baru aktif
  # setelah login ulang, jadi kita bungkus binary-nya supaya langsung benar
  # walau terminal belum di-restart.
  flutter = pkgs.writeShellScriptBin "flutter" ''
    export ANDROID_HOME="${androidSdk}/libexec/android-sdk"
    export ANDROID_SDK_ROOT="$ANDROID_HOME"
    export JAVA_HOME="${pkgs.jdk17}"
    exec ${pkgs.flutter}/bin/flutter "$@"
  '';
in
{
  # Terima lisensi Android SDK otomatis, biar build tidak berhenti nanya.
  nixpkgs.config.android_sdk.accept_license = true;

  environment.systemPackages = with pkgs; [
    flutter
    jdk17 # dipakai Gradle / Android build
    android-tools # adb & fastboot
    androidSdk
    mesa-demos # biar `eglinfo` ada (hilangkan hint di flutter doctor)
  ];

  # Flutter & Gradle mencari SDK/JDK lewat environment variable ini.
  environment.sessionVariables = {
    JAVA_HOME = "${pkgs.jdk17}";
    ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
    ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
  };
}
