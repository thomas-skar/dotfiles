{ inputs, ... }:
{
  flake.modules.homeManager.ghostty =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options = {
        custom.enable.ghostty = lib.mkEnableOption "ghostty";

        custom.settings.ghostty = {
          nightly = lib.mkOption {
            type = lib.types.bool;
            default = false;
          };
        };
      };

      config =
        let
          symlinkDirectory = config.custom.settings.symlinkDirectory or "";
          settings = config.custom.settings.ghostty;
        in
        lib.mkIf config.custom.enable.ghostty {
          programs.ghostty = {
            enable = true;
            systemd.enable = true;
            enableZshIntegration = config.programs.zsh.enable;
            enableBashIntegration = config.programs.bash.enable;
            enableFishIntegration = config.programs.fish.enable;
            package = if settings.nightly then inputs.ghostty.packages."x86_64-linux".default else pkgs.ghostty;
          };

          xdg.configFile = lib.mkMerge [
            {
              "ghostty/config.ghostty" = {
                enable = symlinkDirectory == "";
                source = ./config.ghostty;
                force = true;
              };
            }
          ];

          home.activation.ghostty = lib.mkAfter ''
            if [[ -n "${symlinkDirectory}" ]]; then 
              mkdir -p "$HOME/.config/ghostty"
              ln -sf "${symlinkDirectory}/modules/programs/ghostty/config.ghostty" "$HOME/.config/ghostty/config.ghostty"
            fi
          '';
        };
    };
}
