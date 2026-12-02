# ==============================================================================
# Desktop: Umbriel (compositor), Noctalia (shell), Luciole (file manager),
# UWSM (session manager), dan Noctalia Greeter (display manager)
# ==============================================================================
{ pkgs, inputs, ... }:

{
  programs.umbriel.enable = true;
  programs.noctalia.enable = true;
  programs.luciole.enable = true;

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

  services.displayManager.noctalia-greeter = {
    enable = true;
    package = inputs.noctalia-greeter.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };
}
