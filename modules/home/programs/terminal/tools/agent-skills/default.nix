{
  config,
  lib,
  ...
}:
let
  inherit (lib) mkIf;

  cfg = config.wktlnix.programs.terminal.tools.agent-skills;
in
{
  options.wktlnix.programs.terminal.tools.agent-skills = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Whether or not to enable declarative agent skills (agent-skills-nix).";
    };
  };

  config = mkIf cfg.enable {
    # 同步到 ~/.agents/skills；omp 默认通过 skills.enableAgentsUser 读取该目录
    programs.agent-skills = {
      enable = true;
      sources = {
        antfu = {
          input = "antfu-skills";
          subdir = "skills";
        };
        asu = {
          input = "asu-skills";
          subdir = "skills";
        };
        nix-skills = {
          input = "nix-skills";
          subdir = "skills";
        };
      };
      skills.enableAll = true;
      targets.agents.enable = true;
    };
  };
}
