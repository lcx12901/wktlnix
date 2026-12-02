{
  osConfig,
  config,
  lib,
  ...
}:
let
  inherit (lib) mkIf mkEnableOption;

  persist = osConfig.wktlnix.system.persist.enable;

  cfg = config.wktlnix.programs.graphical.browsers.chromium;
in
{
  options.wktlnix.programs.graphical.browsers.chromium = {
    enable = mkEnableOption "Chromium";
  };

  config = mkIf cfg.enable {
    programs.chromium = {
      enable = true;

      extensions = [
        # 广告与追踪
        "ddkjiahejlhfcafbddmgiahcphecmpfh" # uBlock Origin Lite
        "ldpochfccmkkmhdbclfhpagapcfdljkj" # Decentraleyes
        # GitHub
        "hlepfoohegkhhmjieoechaddaejaokhf" # Refined GitHub
        "ficfmibkjjnpogdcfhfokmihanoldbfe" # File Icons for GitHub and GitLab
        # 密码与翻译
        "nngceckbapebfimnlniiiahkandclblb" # Bitwarden Password Manager
        "bpoadfkcbjbfhfodiogcnhhhpibjhbnh" # Immersive Translate
        # 工具
        "dhdgffkkebhmkfjojejmpbldmpobfkfo" # Tampermonkey
      ];
    };

    home.persistence = lib.mkIf persist {
      "/persist" = {
        directories = [ ".config/chromium" ];
      };
    };
  };
}
