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

        home.file.".rustscan.toml".text = ''
          addresses = ["127.0.0.1"]
          scan_order = "Serial"
          batch_size = 65535
          ulimit = 5000
        '';
      };
    };
}
