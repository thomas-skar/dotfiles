{ ... }:
{
  flake.modules.nixos.opencode = { lib, config, ... }: {
    options = {
      custom.enable.opencode = lib.mkEnableOption "opencode";
    };

    config = lib.mkIf config.custom.enable.opencode {
      environment.etc."apparmor.d/nix-opencode-desktop".text = ''
        abi <abi/4.0>,
        include <tunables/global>

        profile nix-opencode-desktop /nix/store/**/bin/opencode-desktop flags=(unconfined) {
          userns,
        }
      '';
    };
  };

  flake.modules.homeManager.opencode =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options = {
        custom.enable.opencode = lib.mkEnableOption "opencode";
      };

      config = lib.mkIf config.custom.enable.opencode {
        programs.opencode = {
          enable = true;
          web.enable = false;
          mutableSettings = true;
          settings = {
            autoupdate = false;
          };
        };

        home.packages = with pkgs; [
          opencode-desktop
        ];

        programs.fish.shellAbbrs = lib.mkMerge [
          {
            ai = "opencode";
            ki = "opencode";
          }
        ];
      };
    };
}
