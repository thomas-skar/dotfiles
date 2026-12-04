{
  flake.homeModules.gh =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options.custom = {
        gh = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
      };

      config = lib.mkIf config.custom.gh {
        home.packages = [ pkgs.gh ];

        programs.fish.shellAbbrs = lib.mkMerge [
          {
            github = "gh";
            gho = "gh repo view --web";
            ghrv = "gh repo view --web";
          }
        ];
      };
    };
}
