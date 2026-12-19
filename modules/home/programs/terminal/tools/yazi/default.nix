{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.wktlnix.programs.terminal.tools.yazi;
in
{
  options.wktlnix.programs.terminal.tools.yazi = {
    enable = mkEnableOption "Whether or not to enable yazi.";
  };

  config = mkIf cfg.enable {
    home.packages =
      let
        optionalPluginPackage =
          plugin: package: lib.optional (builtins.hasAttr plugin config.programs.yazi.plugins) package;
      in
      optionalPluginPackage "ouch" pkgs.ouch ++ optionalPluginPackage "glow" pkgs.glow;

    programs.yazi = {
      enable = true;

      enableBashIntegration = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
      enableZshIntegration = true;

      shellWrapperName = "y";

      inherit (import ./init.nix { inherit config lib; }) initLua;

      keymap = lib.mkMerge [
        (import ./keymap/completion.nix)
        (import ./keymap/help.nix)
        (import ./keymap/manager.nix)
      ];

      plugins = {
        inherit (pkgs.yaziPlugins)
          chmod
          diff
          full-border
          git
          glow
          jump-to-char
          mount
          ouch
          smart-enter
          smart-filter
          sudo
          toggle-pane
          ;
      };

      settings = lib.mkMerge [
        (import ./settings/open.nix)
        (import ./settings/opener.nix { inherit config lib pkgs; })
        (import ./settings/plugin.nix { inherit config lib; })
        {
          log = {
            enabled = false;
          };

          mgr = {
            ratio = [
              1
              3
              4
            ];
            linemode = "custom";
            show_hidden = true;
            sort_fallback = "natural";
            sort_reverse = false;
          };
          preview.wrap = "yes";
        }
      ];
    };
  };
}
