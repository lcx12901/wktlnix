{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib)
    mkIf
    getExe
    getExe'
    ;
  xwayland-satellite = getExe pkgs.xwayland-satellite;
  wl-paste = getExe' pkgs.wl-clipboard "wl-paste";
  cliphist = getExe' pkgs.cliphist "cliphist";
in
{
  config = mkIf config.wktlnix.programs.graphical.wms.niri.enable {
    wayland.windowManager.niri.settings =
      with config.lib.stylix.colors.withHashtag;
      {
        screenshot-path = "${config.xdg.userDirs.pictures}/screenshots/%Y-%m-%d_%H:%M:%S.png";
        hotkey-overlay.skip-at-startup = { };
        prefer-no-csd = { };
        blur = {
          passes = 3;
          offset = 3;
          noise = 0.02;
          saturation = 1.5;
        };
        cursor = {
          xcursor-theme = config.stylix.cursor.name;
          xcursor-size = config.stylix.cursor.size;
        };
        input.keyboard.numlock = { };
        xwayland-satellite.path = xwayland-satellite;
        layout = {
          border = {
            width = 3;
            active-gradient._props = {
              angle = 45;
              from = base07;
              to = base0E;
            };
            inactive-color = base02;
          };
          focus-ring.off = { };
          tab-indicator.hide-when-single-tab = { };
          preset-column-widths._children = map (p: { proportion = p; }) [
            (1. / 4.)
            (1. / 3.)
            (1. / 2.)
            (2. / 3.)
            (3. / 4.)
            (4. / 4.)
          ];
          always-center-single-column = { };
          center-focused-column = "never";
          default-column-display = "tabbed";
          default-column-width.proportion = 0.5;
          empty-workspace-above-first = { };
          gaps = 16;
          shadow.on = { };
          background-color = "transparent";
        };
        animations.window-close.spring._props = {
          damping-ratio = 1.0;
          stiffness = 800;
          epsilon = 0.0001;
        };
        environment = {
          GSK_RENDERER = "gl";
          NIXOS_OZONE_WL = "1";
          MOZ_ENABLE_WAYLAND = "1";
          QT_QPA_PLATFORM = "wayland;xcb";
          QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
          XDG_CURRENT_DESKTOP = "niri";
          XDG_SESSION_TYPE = "wayland";
        };
        _children = [
          {
            spawn-at-startup = [
              wl-paste
              "--watch"
              cliphist
              "store"
            ];
          }
          { spawn-at-startup = [ "noctalia" ]; }
          { spawn-at-startup = [ xwayland-satellite ]; }
        ];
      };
  };
}
