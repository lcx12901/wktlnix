{ lib, pkgs }:

let
  inherit (lib) getExe;
in
(pkgs.formats.yaml { }).generate "omp-config.yml" {
  modelRoles = {
    # GPT-6.2 Sol：核心决策
    default = "gpt/gpt-6.2-sol";
    plan = "gpt/gpt-6.2-sol:xhigh";
    slow = "gpt/gpt-6.2-sol:xhigh";
    designer = "gpt/gpt-6.2-sol:high";
    # DeepSeek：编码执行
    task = "deepseek/deepseek-v4.1-flash-1214";
    advisor = "deepseek/deepseek-v4.1-flash";
    # MiMo：轻量高频
    smol = "opencode-go/mimo-v2.6-flash";
    tiny = "opencode-go/mimo-v2.6-flash";
    commit = "opencode-go/mimo-v2.6-flash";
    memory = "opencode-go/mimo-v2.6-flash";
    vision = "opencode-go/mimo-v2.6-flash";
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
