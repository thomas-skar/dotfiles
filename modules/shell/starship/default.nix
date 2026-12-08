{ ... }:
{
  flake.modules.homeManager.starship = { lib, config, ... }: {
    options = {
      custom.enable.starship = lib.mkEnableOption "starship prompt";
    };

    config =
      let
        symlinkPath = config.custom.settings.symlinkPath or "";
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
              enable = symlinkPath == "";
              source = ./starship.toml;
              force = true;
            };
          }
        ];

        home.activation.starship = lib.mkAfter ''
          if [[ -n "${symlinkPath}" ]]; then
            ln -sf "${symlinkPath}/modules/shell/starship/starship.toml" "$HOME/.config/starship.toml"
          fi
        '';
      };
  };
}
