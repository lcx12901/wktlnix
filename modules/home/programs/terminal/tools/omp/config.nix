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
    advisor = "gpt/gpt-6.2-sol:high";
    task = "opencode-go/deepseek-v4.1-flash";
    smol = "opencode-go/deepseek-v4.1-flash";
    tiny = "opencode-go/deepseek-v4.1-flash";
    commit = "opencode-go/deepseek-v4.1-flash";
    memory = "opencode-go/deepseek-v4.1-flash";
    widget = "opencode-go/deepseek-v4.1-flash";
    vision = "opencode-go/deepseek-v4.1-flash";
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
