{
  lib,
  ...
}:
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
        editors.neovim = {
          enable = true;
          extendConfig = {
            opts = {
              guifont = lib.mkForce "Maple Mono NF CN:h14";
            };
          };
        };
        tools = {
          git = {
            userName = "linchengxu";
            userEmail = "linchengxu@z9yun.com";
          };
          nh = enabled;
          mnemos = enabled;
          omp = enabled;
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

  wayland.windowManager.niri.settings._children = [
    {
      output = {
        _args = [ "DP-2" ];
        "focus-at-startup" = { };
        mode = "1920x1080@100.000";
        scale = 1.0;
      };
    }
    {
      output = {
        _args = [ "HDMI-A-1" ];
        mode = "1920x1080@100.000";
        scale = 1.0;
      };
    }
  ];

  home.stateVersion = "26.05";
}
