{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;

  cfg = config.wktlnix.services.postgresql;
in
{
  options.wktlnix.services.postgresql = {
    enable = mkEnableOption "PostgreSQL with TimescaleDB and pgvector extensions.";
  };

  config = mkIf cfg.enable {
    services.postgresql = {
      enable = true;

      package = pkgs.postgresql_17;

      extensions = with pkgs.postgresql17Packages; [
        timescaledb
        pgvector
      ];

      settings = {
        shared_preload_libraries = [ "timescaledb" ];
        max_locks_per_transaction = 512;
      };
    };

    # Impermanence: PG data under /var/lib/postgresql must survive reboots.
    environment.persistence."/persist".directories = [
      "/var/lib/postgresql"
    ];
  };
}
