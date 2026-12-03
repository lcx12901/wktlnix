{ lib, ... }:
let
  inherit (lib.wktlnix) enabled;
in
{
  wktlnix = {
    user = enabled;

    system.xdg = enabled;

    programs = {
      graphical = {
        wms.niri.enable = true;
      };
      terminal = {
        editors.neovim = enabled;
        emulators.ghostty = {
          fontSize = 15;
        };
        tools = {
          mnemos = enabled;
          nh = enabled;
          omp = enabled;
        };
      };
    };

    scenes = {
      daily = enabled;
      development = {
        enable = true;
        nodejsEnable = true;
      };
    };
  };

  wayland.windowManager.niri.settings.output = {
    _args = [ "DP-1" ];
    mode = "2560x1440@164.998";
    scale = 1.0;
    variable-refresh-rate = { };
  };

  home.stateVersion = "26.05";
}
