{ lib, pkgs }:

let
  inherit (lib) getExe;
in
(pkgs.formats.yaml { }).generate "omp-config.yml" {
  modelRoles = {
    default = "xianyu/deepseek-v4.1-flash:medium";
    plan = "xianyu/deepseek-v4.1-flash:medium";
    slow = "xianyu/deepseek-v4.1-flash:medium";
    designer = "xianyu/deepseek-v4.1-flash:medium";
    smol = "xianyu/deepseek-v4.1-flash:medium";
    vision = "xianyu/deepseek-v4.1-flash:medium";
  };
  setupVersion = 2;
  browser.relay = true;
  startup.quiet = true;
  theme = {
    dark = "dark-catppuccin";
  };
  symbolPreset = "nerd";
  colorBlindMode = true;
  statusLine = {
    preset = "nerd";
    separator = "ascii";
  };
  compaction = {
    enabled = true;
    reserveTokens = 32768;
    keepRecentTokens = 20000;
    autoContinue = true;
  };
  python.interpreter = "${getExe pkgs.python3}";
}
