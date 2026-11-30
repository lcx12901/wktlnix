{
  osConfig,
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf mkEnableOption;

  persist = osConfig.wktlnix.system.persist.enable;

  cfg = config.wktlnix.programs.graphical.browsers.chrome;

  chrome = pkgs.google-chrome;
in
{
  options.wktlnix.programs.graphical.browsers.chrome = {
    enable = mkEnableOption "Google Chrome";
  };

  config = mkIf cfg.enable {
    home = {
      packages = [ chrome ];

      persistence = lib.mkIf persist {
        "/persist" = {
          directories = [ ".config/google-chrome" ];
        };
      };
    };
  };
}
