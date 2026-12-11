{ ... }:
{

  # TODO: move "opencode" to shell; keep "opencode-desktop" in programs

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
    let
      symlinkDirectory = config.custom.settings.symlinkDirectory;
    in
    {
      options = {
        custom.enable.opencode = lib.mkEnableOption "opencode";
      };

      config = lib.mkIf config.custom.enable.opencode {
        programs.opencode = {
          enable = true;
          web.enable = false;
        };

        home.packages = with pkgs; [
          opencode-desktop
        ];

        xdg.configFile = lib.mkMerge [
          {
            "opencode/settings.jsonc" = {
              enable = symlinkDirectory == "";
              source = ./opencode.jsonc;
              force = true;
            };
          }
        ];

        programs.fish.shellAbbrs = lib.mkMerge [
          {
            ai = "opencode";
            ki = "opencode";
            claude = "opencode";
          }
        ];

        home.activation.opencode = lib.mkAfter ''
          if [[ -n "${symlinkDirectory}" ]]; then
            mkdir -p "$HOME/.config/opencode"
            ln -sf "${symlinkDirectory}/modules/programs/opencode/opencode.jsonc" "$HOME/.config/opencode/opencode.jsonc"
          fi
        '';
      };
    };
}
