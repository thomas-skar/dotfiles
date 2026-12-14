{ ... }:
{
  flake.modules.homeManager.rom =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options = {
        custom.enable.rom = lib.mkEnableOption "nix output monitor: https://github.com/manic-systems/rom";
      };

      config = lib.mkIf config.custom.enable.rom {
        home.packages = [ pkgs.rom ];
      };
    };
}
