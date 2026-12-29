{ lib, pkgs }:

let
  inherit (lib) getExe;
in
(pkgs.formats.yaml { }).generate "omp-config.yml" {
  modelRoles = {
    default = "gpt/gpt-6.2-sol";
    plan = "gpt/gpt-6.2-sol:xhigh";
    slow = "gpt/gpt-6.2-sol:xhigh";
    designer = "gpt/gpt-6.2-sol:high";
    advisor = "gpt/gpt-6.3-astra:high";
    task = "opencode-go/deepseek-v4.1-flash-1214";
    smol = "opencode-go/deepseek-v4.1-flash-1214";
    tiny = "opencode-go/deepseek-v4.1-flash-1214";
    commit = "opencode-go/deepseek-v4.1-flash-1214";
    memory = "opencode-go/deepseek-v4.1-flash-1214";
    widget = "opencode-go/deepseek-v4.1-flash-1214";
    vision = "opencode-go/deepseek-v4.1-flash-1214";
  };
  advisor.enabled = true;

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
