{
  osConfig,
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib)
    mkIf
    mkEnableOption
    ;
  inherit (lib.wktlnix) enabled;

  persist = osConfig.wktlnix.system.persist.enable;

  cfg = config.wktlnix.programs.terminal.tools.omp;

  yaml = pkgs.formats.yaml { };

  modelsFile = yaml.generate "omp-models.yml" {
    providers = {
      opencode-go.apiKey = "!cat ${config.sops.secrets."OPENCODE_API_KEY".path}";
      deepseek = {
        baseUrl = "https://688.qzz.io/v1";
        apiKey = "!cat ${config.sops.secrets."XY_DS_API_KEY".path}";
        api = "openai-completions";
        models = [
          {
            id = "deepseek-v4.1-flash-1214";
            name = "Deepseek V4.1-flash-1214";
            reasoning = true;
            input = [
              "text"
              "image"
            ];
            contextWindow = 1000000;
            maxTokens = 65536;
          }
        ];
      };
      gpt = {
        baseUrl = "https://688.qzz.io/v1";
        apiKey = "!cat ${config.sops.secrets."XY_GPT_API_KEY".path}";
        api = "openai-completions";
        models = [
          {
            id = "gpt-6.2-sol";
            name = "GPT-6.2 Sol";
            reasoning = true;
            input = [
              "text"
              "image"
            ];
            contextWindow = 1050000;
            maxTokens = 128000;
          }
          {
            id = "gpt-6.3-astra";
            name = "GPT-6.2 Astra";
            reasoning = true;
            input = [
              "text"
              "image"
            ];
            contextWindow = 1050000;
            maxTokens = 128000;
          }
        ];
      };
    };
  };

  configFile = import ./config.nix { inherit lib pkgs; };
  lspFile = import ./lsp.nix { inherit config lib pkgs; };
  mcpFile = import ./mcp.nix { inherit config lib pkgs; };
in
{
  options.wktlnix.programs.terminal.tools.omp = {
    enable = mkEnableOption "omp";
  };

  config = mkIf cfg.enable {
    wktlnix.programs.graphical.browsers.chromium = enabled;

    home = {
      packages = [ pkgs.llm-agents.omp ];

      sessionVariables =
        let
          # 引用 chrome 模块的 finalPackage，保证和实际安装的是同一个二进制（含 Widevine）
          chromePath = lib.getExe config.programs.chromium.finalPackage;
        in
        {
          CHROME_PATH = chromePath;
          PUPPETEER_EXECUTABLE_PATH = chromePath;
        };

      activation = {
        ompConfig = {
          after = [ "writeBoundary" ];
          before = [ ];
          data = ''
            run mkdir -p "$HOME/.omp/agent"
            run install -m 600 ${configFile} "$HOME/.omp/agent/config.yml"
            run install -m 600 ${modelsFile} "$HOME/.omp/agent/models.yml"
            run install -m 600 ${lspFile} "$HOME/.omp/agent/lsp.yml"
            run install -m 600 ${mcpFile} "$HOME/.omp/agent/mcp.json"
            run install -m 600 ${./agent/RULES.md} "$HOME/.omp/RULES.md"
          '';
        };
      };

      persistence = lib.mkIf persist {
        "/persist" = {
          directories = [
            ".omp"
          ];
        };
      };
    };

    # providers.opencode-go 的 apiKey，models.yml 用 !cat 读取
    sops.secrets = {
      "OPENCODE_API_KEY" = { };
      "XY_DS_API_KEY" = { };
      "XY_GPT_API_KEY" = { };
    };
  };
}
