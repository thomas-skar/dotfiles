{ ... }:
{
  flake.modules.homeManager.bat = { lib, config, ... }: {
    options = {
      custom.enable.bat = lib.mkEnableOption "bat";

      custom.settings.bat.config = lib.mkOption {
        type = lib.types.attrs;
        default = { };
      };
    };

    config = lib.mkIf config.custom.enable.bat {
      programs.bat = {
        enable = true;
        config = config.custom.settings.bat.config;
      };

      # TODO: environment variables: BAT_THEME, BAT_PAGER ?

      programs.fish.shellAbbrs = lib.mkMerge [
        {
          cat = "bat -P"; # --paging=never
        }
      ];
    };
  };
}
