{
  flake.homeModules.rustscan =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options.custom = {
        rustscan = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
      };

      config = lib.mkIf config.custom.rustscan {
        home.packages = [ pkgs.rustscan ];
      };
    };
}
