# Fish shell
#
# Catatan: `fish_variables` (variabel universal) dan `conf.d/` (oh-my-fish)
# tidak dikelola di sini karena ditulis sendiri oleh fish/OMF saat runtime.
{ ... }:

{
  xdg.configFile = {
    "fish/config.fish".source = ./files/fish/config.fish;

    "fish/functions/ff.fish".source = ./files/fish/functions/ff.fish;
    "fish/functions/fish_prompt.fish".source = ./files/fish/functions/fish_prompt.fish;
    "fish/functions/logseq.fish".source = ./files/fish/functions/logseq.fish;
    "fish/functions/push.fish".source = ./files/fish/functions/push.fish;
    "fish/functions/reboot-windows.fish".source = ./files/fish/functions/reboot-windows.fish;
  };
}
