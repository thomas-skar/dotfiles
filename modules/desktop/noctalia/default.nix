{ inputs, ... }:
{
  flake.nixosModules.noctalia = {
    nix.settings = {
      trusted-substituters = [ "https://noctalia.cachix.org" ];
      trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    };

    home-manager.sharedModules = [
      {
        imports = [ inputs.noctalia.homeModules.default ];
      }
    ];
  };

  flake.homeModules.noctalia = { lib, config, ... }: {
    options.custom = {
      noctalia = lib.mkOption {
        type = lib.types.bool;
        default = true;
      };
    };

    config =
      let
        cfg = config.custom;
      in
      lib.mkIf cfg.noctalia {
        programs.noctalia = {
          enable = true;
          systemd.enable = false;
        };

        xdg.configFile = lib.mkMerge [
          {
            "noctalia/config.toml" = {
              enable = cfg.repo == "";
              source = ./config.toml;
              force = true;
            };
            "noctalia/palettes/custom.json" = {
              enable = cfg.repo == "";
              source = ./palette.json;
              force = true;
            };
          }
        ];

        xdg.desktopEntries."dev.noctalia.Noctalia" = {
          name = "Noctalia";
          noDisplay = true;
        };

        home.activation.noctalia = lib.mkAfter ''
          if [[ -n "${cfg.repo}" ]]; then
            mkdir -p "$HOME/.config/noctalia"
            ln -sf "${cfg.repo}/modules/desktop/noctalia/config.toml" "$HOME/.config/noctalia/config.toml"
            mkdir -p "$HOME/.config/noctalia/palettes"
            ln -sf "${cfg.repo}/modules/desktop/noctalia/palette.json" "$HOME/.config/noctalia/palettes/custom.json"
          fi
        '';
      };
  };

}
