# Umbriel compositor
#
# Hanya config.toml yang dikelola. File noctalia.toml (warna) sengaja
# dibiarkan karena dibuat otomatis oleh Noctalia setiap ganti tema.
{ ... }:

{
  xdg.configFile."umbriel/config.toml".source = ./files/umbriel.toml;
}
