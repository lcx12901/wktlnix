{
  osConfig,
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf mkEnableOption;
  inherit (lib.wktlnix) enabled;

  niri = osConfig.programs.niri.package;

  cfg = config.wktlnix.programs.graphical.wms.niri;
in
{
  imports = [
    ./modules/bind.nix
    ./modules/startup.nix
    ./modules/window-rule.nix
  ];

  options.wktlnix.programs.graphical.wms.niri = {
    enable = mkEnableOption "Whether or not to enable niri.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [ wl-clipboard ];

    wayland.windowManager.niri = {
      enable = true;
      package = niri;
      # Keep current behavior: xwayland-satellite is spawned explicitly at
      # startup (see startup.nix) and pointed at by config, not picked up
      # from PATH where niri could race a second instance.
      xwaylandSatellitePackage = null;
      # Portal config stays system-managed (nixpkgs module) plus the
      # user-level file from wktlnix.system.xdg; letting the HM module
      # install its own would collide with that file.
      portalPackage = null;
      # niri.service is already provided system-wide; don't duplicate it
      # into ~/.config/systemd/user.
      systemd.enable = false;
    };

    wktlnix = {
      programs = {
        terminal = {
          emulators.ghostty = enabled;
          tools.zellij = enabled;
        };
        graphical = {
          browsers = {
            chromium = enabled;
            zen = enabled;
          };
          bars.noctalia = enabled;

          addons = {
            fcitx5 = enabled;
          };
        };
      };

      services = {
        cliphist = {
          enable = true;
          systemdTargets = [ "niri.service" ];
        };
        flameshot = enabled;
      };
    };
  };
}
