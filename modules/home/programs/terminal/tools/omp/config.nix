{ lib, pkgs }:

let
  inherit (lib) getExe;

  antfuSkills = pkgs.fetchFromGitHub {
    owner = "antfu";
    repo = "skills";
    rev = "0ecc25a6dcc805074133f7315fb6965450c70990";
    sha256 = "sha256-HHc2baoEU7n9m04HTnp4uFwtUZqmn6Cc80ABLToBVWo=";
  };

  asuSkills = pkgs.fetchFromGitHub {
    owner = "Hisn00w";
    repo = "ASu-skills";
    rev = "5d6592acadcd77385a884c1de042986486cfe2bc";
    sha256 = "sha256-lNCMhMsmt8h3YMA2lTOIpdbWxzK4OvOOOq2RZmGMfPk=";
  };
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

  skills.customDirectories = [
    "${antfuSkills}/skills"
    "${asuSkills}/skills"
  ];
}
