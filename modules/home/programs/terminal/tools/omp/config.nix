{ lib, pkgs }:

let
  inherit (lib) getExe;
in
(pkgs.formats.yaml { }).generate "omp-config.yml" {
  modelRoles = {
    # GPT-6.3 Astra：核心决策
    default = "gpt/gpt-6.3-astra";
    plan = "gpt/gpt-6.3-astra:xhigh";
    slow = "gpt/gpt-6.3-astra:xhigh";
    # GPT-6.2 Sol: 专业设计与审查
    designer = "gpt/gpt-6.2-sol:high";
    advisor = "opencode-go/deepseek-v4.1-flash-1214";
    # DeepSeek: Agent执行
    task = "opencode-go/deepseek-v4.1-flash-1214";
    # MiMo: 轻量任务与多模态
    smol = "opencode-go/mimo-v2.6-flash";
    tiny = "opencode-go/mimo-v2.6-flash";
    commit = "opencode-go/mimo-v2.6-flash";
    memory = "opencode-go/mimo-v2.6-flash";
    widget = "opencode-go/mimo-v2.6-flash";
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
