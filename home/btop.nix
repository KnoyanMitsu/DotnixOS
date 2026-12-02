# btop
#
# Catatan: btop bisa menulis ulang btop.conf saat kamu ubah setting dari dalam
# aplikasi. Kalau file ini dikelola Home Manager (read-only), perubahan dari
# dalam btop tidak akan tersimpan. Edit di sini lalu rebuild.
{ ... }:

{
  xdg.configFile."btop/btop.conf".source = ./files/btop.conf;
}
