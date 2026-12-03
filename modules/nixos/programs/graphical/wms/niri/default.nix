{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf mkEnableOption;
  inherit (lib.wktlnix) enabled;

  cfg = config.wktlnix.programs.graphical.wms.niri;
in
{
  options.wktlnix.programs.graphical.wms.niri = {
    enable = mkEnableOption "Whether or not to enable niri.";
  };

  config = mkIf cfg.enable {
    programs.niri = {
      enable = true;
      package = pkgs.niri;
    };

    # polkit authentication agent, used by udisks2/brightnessctl/...
    # (replaces the unit niri-flake used to ship as niri-flake-polkit.service)
    systemd.user.services.niri-polkit-agent = {
      description = "PolicyKit Authentication Agent";
      after = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      wantedBy = [ "niri.service" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };

    wktlnix = {
      display-managers = {
        sddm = enabled;
      };

      services = {
        dbus = enabled;
      };
      theme.stylix = enabled;
    };

    services = {
      # needed for GNOME services outside of GNOME Desktop
      udev.packages = with pkgs; [ gnome-settings-daemon ];
    };

    # xdg-desktop-portal backend for screenshots and file dialogs
    xdg.portal.enable = true;

    environment.systemPackages = with pkgs; [
      xdg-desktop-portal-wlr
      xdg-utils
    ];

    # Wayland 优化：强制 SDL 应用使用 Wayland 原生渲染
    environment.variables = {
      SDL_RENDER_DRIVER = "opengl";
      SDL_VIDEODRIVER = "wayland";
    };
  };
}
