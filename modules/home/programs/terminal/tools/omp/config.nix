{ lib, pkgs }:

let
  inherit (lib) getExe;
in
(pkgs.formats.yaml { }).generate "omp-config.yml" {
  modelRoles = {
    default = "opencode-go/mimo-v2.6-flash:medium";
    plan = "opencode-go/mimo-v2.6-flash:medium";
    slow = "opencode-go/mimo-v2.6-flash:medium";
    designer = "opencode-go/mimo-v2.6-flash:medium";
    smol = "opencode-go/mimo-v2.6-flash:medium";
    vision = "opencode-go/qwen3.5-plus:medium";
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
