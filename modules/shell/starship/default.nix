{ ... }:
{
  flake.modules.homeManager.starship = { lib, config, ... }: {
    options = {
      custom.enable.starship = lib.mkEnableOption "starship prompt";
    };

    config =
      let
        symlinkDirectory = config.custom.settings.symlinkDirectory or "";
      in
      lib.mkIf config.custom.enable.starship {
        programs.starship = {
          enable = true;
          enableTransience = false;
          enableInteractive = true;
          enableZshIntegration = config.programs.zsh.enable;
          enableBashIntegration = config.programs.bash.enable;
          enableFishIntegration = config.programs.fish.enable;
          enableNushellIntegration = config.programs.nushell.enable;
        };

        xdg.configFile = lib.mkMerge [
          {
            "starship.toml" = {
              enable = symlinkDirectory == "";
              source = ./starship.toml;
              force = true;
            };
          }
        ];

        home.activation.starship = lib.mkAfter ''
          if [[ -n "${symlinkDirectory}" ]]; then
            ln -sf "${symlinkDirectory}/modules/shell/starship/starship.toml" "$HOME/.config/starship.toml"
          fi
        '';
      };
  };
}
