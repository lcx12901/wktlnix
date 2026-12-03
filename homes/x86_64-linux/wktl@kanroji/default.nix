{
  osConfig,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.wktlnix) enabled;

  persist = osConfig.wktlnix.system.persist.enable;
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
          distrobox = enabled;
          nh = enabled;
        };
      };
    };

    scenes = {
      daily = enabled;
      business = enabled;
      development = {
        enable = true;
        nodejsEnable = true;
      };
      music = enabled;
    };
  };

  wayland.windowManager.niri.settings.output = {
    _args = [ "DP-1" ];
    mode = "2560x1440@164.998";
    scale = 1.0;
    variable-refresh-rate = { };
  };

  home = {
    packages = with pkgs; [
      tsukimi
    ];

    persistence = lib.mkIf persist {
      "/persist" = {
        directories = [ ".qingsheng" ];
      };
    };

    stateVersion = "26.05";
  };
}
