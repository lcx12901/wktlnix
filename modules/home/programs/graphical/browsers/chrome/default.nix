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
in
{
  options.wktlnix.programs.graphical.browsers.chrome = {
    enable = mkEnableOption "Chromium";
  };

  config = mkIf cfg.enable {
    programs.chromium = {
      enable = true;

      package = pkgs.chromium.override {
        enableWideVine = true;
      };

      extensions = [
        # 广告与追踪
        "ddkjiahejlhfcafbddmgiahcphecmpfh" # uBlock Origin Lite
        "ldpochfccmkkmhdbclfhpagapcfdljkj" # Decentraleyes
        "edmmgjenmhjdgjahpklgdjjibgcgkjag" # Remove YouTube tracking
        "mnjggcdmjocbbbhaepdhchncahnbgone" # SponsorBlock
        # YouTube 体验
        "gebbhagfogifgggkldgodflihgfeippi" # Return YouTube Dislike
        "mfengiknfnndchbhjmgjjffjndklkpcm" # Remove YouTube End Cards & End Screen Videos
        # GitHub
        "hlepfoohegkhhmjieoechaddaejaokhf" # Refined GitHub
        "ficfmibkjjnpogdcfhfokmihanoldbfe" # File Icons for GitHub and GitLab
        # 密码与翻译
        "nngceckbapebfimnlniiiahkandclblb" # Bitwarden Password Manager
        "bpoadfkcbjbfhfodiogcnhhhpibjhbnh" # Immersive Translate
        # 工具
        "dhdgffkkebhmkfjojejmpbldmpobfkfo" # Tampermonkey
        "kdbmhfkmnlmbkgbabkdealhhbfhlmmon" # SteamDB
      ];
    };

    home.persistence = lib.mkIf persist {
      "/persist" = {
        directories = [ ".config/chromium" ];
      };
    };
  };
}
