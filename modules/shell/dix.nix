{ ... }:
{
  flake.modules.homeManager.dix =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options = {
        custom.enable.dix = lib.mkEnableOption "diff nix: https://github.com/manic-systems/dix";
      };

      config = lib.mkIf config.custom.enable.dix {
        home.packages = [ pkgs.dix ];
      };
    };
}
