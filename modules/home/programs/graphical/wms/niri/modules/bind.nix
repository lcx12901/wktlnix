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
    concatMap
    listToAttrs
    range
    ;

  noctalia =
    cmd:
    [
      "noctalia"
      "msg"
    ]
    ++ (pkgs.lib.splitString " " cmd);

  flameshot = getExe config.services.flameshot.package;
  telegram = getExe pkgs.telegram-desktop;
  wpctl = getExe' pkgs.wireplumber "wpctl";
  ghostty = getExe config.programs.ghostty.package;
  zen-browser = getExe' config.programs.zen-browser.package "zen-twilight";
in
{
  config = mkIf config.wktlnix.programs.graphical.wms.niri.enable {
    wayland.windowManager.niri.settings.binds =
      {
        "Mod+W".spawn = noctalia "panel-toggle launcher";
        "Mod+X" = {
          _props.repeat = false;
          spawn = noctalia "panel-toggle clipboard";
        };
        "Mod+Shift+P".spawn = noctalia "session lock";
        "Mod+Shift+Slash".show-hotkey-overlay = { };
        "Mod+Return".spawn = [ ghostty ];
        "Mod+T".spawn = [ telegram ];
        "Mod+B".spawn = [ zen-browser ];
        "Mod+Space".toggle-column-tabbed-display = { };
        "XF86AudioRaiseVolume" = {
          _props.allow-when-locked = true;
          spawn = [
            wpctl
            "set-volume"
            "@DEFAULT_AUDIO_SINK@"
            "0.1+"
          ];
        };
        "XF86AudioLowerVolume" = {
          _props.allow-when-locked = true;
          spawn = [
            wpctl
            "set-volume"
            "@DEFAULT_AUDIO_SINK@"
            "0.1-"
          ];
        };
        "XF86AudioMute" = {
          _props.allow-when-locked = true;
          spawn = [
            wpctl
            "set-volume"
            "@DEFAULT_AUDIO_SINK@"
            "toggle"
          ];
        };
        "XF86AudioMicMute" = {
          _props.allow-when-locked = true;
          spawn = [
            wpctl
            "set-volume"
            "@DEFAULT_AUDIO_SOURCE@"
            "toggle"
          ];
        };
        "Mod+Q".close-window = { };
        "Mod+O" = {
          _props.repeat = false;
          toggle-overview = { };
        };
        "Mod+Left".focus-column-left = { };
        "Mod+Down".focus-window-down = { };
        "Mod+Up".focus-window-up = { };
        "Mod+Right".focus-column-right = { };
        "Mod+H".focus-column-or-monitor-left = { };
        "Mod+J".focus-window-or-workspace-down = { };
        "Mod+K".focus-window-or-workspace-up = { };
        "Mod+L".focus-column-or-monitor-right = { };
        "Mod+Shift+Left".move-column-left = { };
        "Mod+Shift+Down".move-window-down = { };
        "Mod+Shift+Up".move-window-up = { };
        "Mod+Shift+Right".move-column-right = { };
        "Mod+Shift+H".move-column-left-or-to-monitor-left = { };
        "Mod+Shift+J".move-window-down-or-to-workspace-down = { };
        "Mod+Shift+K".move-window-up-or-to-workspace-up = { };
        "Mod+Shift+L".move-column-right-or-to-monitor-right = { };
        "Mod+Home".focus-column-first = { };
        "Mod+End".focus-column-last = { };
        "Mod+Ctrl+Home".move-column-to-first = { };
        "Mod+Ctrl+End".move-column-to-last = { };
        "Mod+Ctrl+Left".focus-monitor-left = { };
        "Mod+Ctrl+Down".focus-monitor-down = { };
        "Mod+Ctrl+Up".focus-monitor-up = { };
        "Mod+Ctrl+Right".focus-monitor-right = { };
        "Mod+Ctrl+H".focus-monitor-left = { };
        "Mod+Ctrl+J".focus-monitor-down = { };
        "Mod+Ctrl+K".focus-monitor-up = { };
        "Mod+Ctrl+L".focus-monitor-right = { };
        "Mod+Shift+Ctrl+Left".move-column-to-monitor-left = { };
        "Mod+Shift+Ctrl+Down".move-column-to-monitor-down = { };
        "Mod+Shift+Ctrl+Up".move-column-to-monitor-up = { };
        "Mod+Shift+Ctrl+Right".move-column-to-monitor-right = { };
        "Mod+Shift+Ctrl+H".move-column-to-monitor-left = { };
        "Mod+Shift+Ctrl+J".move-column-to-monitor-down = { };
        "Mod+Shift+Ctrl+K".move-column-to-monitor-up = { };
        "Mod+Shift+Ctrl+L".move-column-to-monitor-right = { };
        "Mod+Page_Down".focus-workspace-down = { };
        "Mod+Page_Up".focus-workspace-up = { };
        "Mod+U".focus-workspace-down = { };
        "Mod+I".focus-workspace-up = { };
        "Mod+Shift+Page_Down".move-column-to-workspace-down = { };
        "Mod+Shift+Page_Up".move-column-to-workspace-up = { };
        "Mod+Shift+U".move-column-to-workspace-down = { };
        "Mod+Shift+I".move-column-to-workspace-up = { };
        "Mod+Ctrl+Page_Down".move-workspace-down = { };
        "Mod+Ctrl+Page_Up".move-workspace-up = { };
        "Mod+Ctrl+U".move-workspace-down = { };
        "Mod+Ctrl+I".move-workspace-up = { };
        "Mod+Shift+WheelScrollDown" = {
          _props.cooldown-ms = 150;
          focus-workspace-down = { };
        };
        "Mod+Shift+WheelScrollUp" = {
          _props.cooldown-ms = 150;
          focus-workspace-up = { };
        };
        "Mod+WheelScrollDown".focus-column-right = { };
        "Mod+WheelScrollUp".focus-column-left = { };
        "Mod+F".toggle-window-floating = { };
        "Mod+Shift+F".toggle-windowed-fullscreen = { };
        "Mod+Tab".focus-window-previous = { };
        "Mod+Shift+Tab".switch-focus-between-floating-and-tiling = { };
        "Mod+BracketLeft".consume-or-expel-window-left = { };
        "Mod+BracketRight".consume-or-expel-window-right = { };
        "Mod+Comma".consume-window-into-column = { };
        "Mod+Period".expel-window-from-column = { };
        "Mod+R" = {
          _props.repeat = false;
          switch-preset-column-width = { };
        };
        "Mod+Shift+R" = {
          _props.repeat = false;
          switch-preset-window-height = { };
        };
        "Mod+Ctrl+R".reset-window-height = { };
        "Mod+M" = {
          _props.repeat = false;
          maximize-column = { };
        };
        "Mod+Shift+M" = {
          _props.repeat = false;
          fullscreen-window = { };
        };
        "Mod+Z".center-column = { };
        "Mod+Minus" = {
          _props.repeat = false;
          set-column-width = "-10%";
        };
        "Mod+Equal" = {
          _props.repeat = false;
          set-column-width = "+10%";
        };
        "Mod+Shift+Minus" = {
          _props.repeat = false;
          set-window-height = "-10%";
        };
        "Mod+Shift+Equal" = {
          _props.repeat = false;
          set-window-height = "+10%";
        };
        "Print".spawn = [
          flameshot
          "gui"
        ];
        "Shift+Print".screenshot._props.show-pointer = false;
        "Ctrl+Print".screenshot-screen._props.write-to-disk = false;
        "Alt+Print".screenshot-window._props.write-to-disk = false;
        "Mod+Shift+Q".quit = { };
        "Mod+E".expand-column-to-available-width = { };
        "Mod+Shift+S".toggle-keyboard-shortcuts-inhibit = { };
        "Mod+Shift+C".set-dynamic-cast-window = { };
        "Mod+Shift+Ctrl+C".clear-dynamic-cast-target = { };
      }
      // listToAttrs (
        concatMap (n: [
          {
            name = "Mod+${toString n}";
            value.focus-workspace = n;
          }
          {
            name = "Mod+Shift+${toString n}";
            value.move-column-to-workspace = n;
          }
        ]) (range 1 9)
      );
  };
}
