{ ... }:
{
  flake.modules.homeManager.ripgrep = { lib, config, ... }: {
    options = {
      custom.enable.ripgrep = lib.mkEnableOption "ripgrep";
    };

    config = lib.mkIf config.custom.enable.ripgrep {
      programs.ripgrep.enable = true;
      programs.ripgrep-all.enable = true;

      programs.fish.shellAbbrs = {
        grep = "rg";
        ripgrep = "rg";
      };
    };
  };
}
