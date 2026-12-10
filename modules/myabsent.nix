# ==============================================================================
# MyAbsent — dependensi project (Backend Go + Face Recognition Python)
#
# Tidak perlu venv/pip: semua paket Python dipasang lewat Nix.
# Flutter + Android SDK sudah ada di modules/flutter.nix.
# Docker sengaja TIDAK dipasang (project dijalankan native / tanpa container).
#
# Dibuat agar cocok dengan:
#   Backend/go.mod              -> Go 1.26
#   face_reg/requirements.txt   -> flask, gunicorn, numpy, pillow, opencv
#   PostgreSQL                  -> psql client + server 16
# ==============================================================================
{ pkgs, ... }:

let
  # Python 3.12 + paket setara requirements.txt.
  # (3.11 sengaja tidak dipakai: `flask` di sana menarik sphinx-9.1.0 yang
  #  ditandai broken di nixpkgs unstable, sehingga evaluasi config gagal.)
  # opencv4 di sini menggantikan opencv-python-headless.
  faceRegPython = pkgs.python312.withPackages (ps: with ps; [
    flask
    gunicorn
    numpy
    pillow
    opencv4
    pytest        # untuk face_reg/tests
  ]);
in
{
  # Di nixpkgs unstable, sphinx-9.1.0 ditandai "broken" untuk Python 3.11 dan
  # sebagian hook internal masih menyentuhnya. Ini hanya melonggarkan evaluasi;
  # project tetap memakai Python 3.12 di atas.
  #nixpkgs.config.problems.handlers.sphinx.unsupportedPython = "warn";

  environment.systemPackages = with pkgs; [
    # --- Backend Go ---
    go_1_26

    # --- Database (psql client + server lokal) ---
    postgresql_16

    # --- Face Recognition (Python) ---
    #faceRegPython
    #sqlite

    # --- Runtime helper (open_filex, camera, dsb.) ---
    curl
    unzip
    which
    xdg-utils
    v4l-utils        # akses kamera /dev/video*
    libcamera
  ];

  # --- OPSIONAL: PostgreSQL lokal tanpa Docker ---
  # Kalau mau DB langsung di host, hapus komentar di bawah lalu sesuaikan
  # DATABASE_URL (mis. postgres://postgres@localhost:5432/myabsent?sslmode=disable).
  #
  # services.postgresql = {
  #   enable = true;
  #   package = pkgs.postgresql_16;
  #   settings = {
  #     listen_addresses = "127.0.0.1";
  #     port = 5432;
  #   };
  #   authentication = pkgs.lib.mkOverride 10 ''
  #     local all all trust
  #     host  all all 127.0.0.1/32 trust
  #     host  all all ::1/128      trust
  #   '';
  #   ensureDatabases = [ "myabsent" ];
  #   ensureUsers = [{
  #     name = "postgres";
  #     ensureDBOwnership = true;
  #   }];
  # };
}
