{ ... }:
{
  flake.modules.homeManager.mise =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options = {
        custom.enable.mise = lib.mkEnableOption "mise";
      };

      config =
        let
          symlinkDirectory = config.custom.settings.symlinkDirectory or "";
        in
        lib.mkIf config.custom.enable.mise {
          home.packages = [ pkgs.usage ];

          programs.mise = {
            enable = true;
            enableZshIntegration = config.programs.zsh.enable;
            enableBashIntegration = config.programs.bash.enable;
            enableFishIntegration = config.programs.fish.enable;
            enableNushellIntegration = config.programs.nushell.enable;
          };

          programs.fish.shellAbbrs = lib.mkMerge [
            {
              m = "mise";
              mr = "mise run";
            }
          ];

          xdg.configFile = lib.mkMerge [
            {
              "mise/config.toml" = {
                enable = symlinkDirectory == "";
                source = ./config.toml;
                force = true;
              };
            }
          ];

          home.activation.mise = lib.mkAfter ''
            if [[ -n "${symlinkDirectory}" ]]; then
              mkdir -p "$HOME/.config/mise"
              ln -sf "${symlinkDirectory}/modules/shell/mise/config.toml" "$HOME/.config/mise/config.toml"
            fi
          '';
        };
    };
}
