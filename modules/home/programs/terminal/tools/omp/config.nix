{ lib, pkgs }:

let
  inherit (lib) getExe;
in
(pkgs.formats.yaml { }).generate "omp-config.yml" {
  modelRoles = {
    default = "opencode-go/mimo-v2.6-flash:xhigh";
    plan = "opencode-go/mimo-v2.6-flash:xhigh";
    slow = "opencode-go/mimo-v2.6-flash:xhigh";
    designer = "opencode-go/mimo-v2.6-flash:xhigh";
    smol = "opencode-go/mimo-v2.6-flash:xhigh";
    vision = "opencode-go/qwen3.5-plus:high";
  };
  setupVersion = 2;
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
