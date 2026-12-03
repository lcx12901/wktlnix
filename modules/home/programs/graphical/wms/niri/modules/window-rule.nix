{ config, lib, ... }:
let
  inherit (lib) mkIf;
in
{
  config = mkIf config.wktlnix.programs.graphical.wms.niri.enable {
    wayland.windowManager.niri.settings._children = [
      {
        window-rule._children = [
          { draw-border-with-background = false; }
          { geometry-corner-radius = 12.0; }
          { clip-to-geometry = true; }
        ];
      }
      {
        window-rule._children = [
          { match._props.app-id = "^org\.gnome\.Nautilus$"; }
          { match._props.title = "flameshot-pin"; }
          { open-floating = true; }
        ];
      }
      {
        window-rule._children = [
          { match._props.title = "^yysls\.exe$"; }
          { open-fullscreen = true; }
        ];
      }
      {
        window-rule._children = [
          { match._props.app-id = "^zen-twilight$"; }
          { match._props.app-id = "^org\.telegram\.desktop$"; }
          { match._props.app-id = "^Bytedance-feishu$"; }
          { match._props.app-id = "wechat"; }
          { match._props.app-id = "kitty"; }
          { match._props.app-id = "^com\.mitchellh\.ghostty$"; }
          { match._props.app-id = "neovide"; }
          { match._props.app-id = "dev\.zed\.Zed"; }
          { opacity = 0.85; }
          {
            background-effect.blur = true;
          }
        ];
      }
      {
        window-rule._children = [
          {
            match._props = {
              app-id = "^Bytedance-feishu$";
              title = "图片";
            };
          }
          { open-floating = true; }
          { open-fullscreen = false; }
          { opacity = 1.00; }
        ];
      }
      {
        window-rule._children = [
          { match._props.app-id = "wechat"; }
          { open-focused = false; }
        ];
      }
      {
        layer-rule._children = [
          { match._props.namespace = "^noctalia-wallpaper*"; }
          { place-within-backdrop = true; }
        ];
      }
      {
        overview.workspace-shadow.off = { };
      }
    ];
  };
}
