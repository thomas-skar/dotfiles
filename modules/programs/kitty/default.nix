{
  flake.homeModules.kitty = { lib, config, ... }: {
    options.custom = {
      kitty = lib.mkOption {
        type = lib.types.bool;
        default = true;
      };
    };

    config =
      let
        cfg = config.custom;
      in
      lib.mkIf cfg.kitty {
        programs.kitty = {
          enable = true;
          enableGitIntegration = config.programs.git.enable;
          shellIntegration = {
            enableZshIntegration = config.programs.zsh.enable;
            enableBashIntegration = config.programs.bash.enable;
            enableFishIntegration = config.programs.fish.enable;
          };
        };

        xdg.configFile = lib.mkMerge [
          (lib.mkIf (cfg.repo == "") {
            "kitty/kitty.conf" = {
              source = ./kitty.conf;
              force = true;
            };
          })
          (lib.mkIf (cfg.repo == "") {
            "kitty/quick-access-terminal.conf" = {
              source = ./quick-access-terminal.conf;
              force = true;
            };
          })
        ];

        home.activation.kitty = lib.mkAfter ''
          if [[ -n "${cfg.repo}" ]]; then
            mkdir -p "$HOME/.config/kitty"
            ln -sf "${cfg.repo}/modules/programs/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"
            ln -sf "${cfg.repo}/modules/programs/kitty/quick-access-terminal.conf" "$HOME/.config/kitty/quick-access-terminal.conf"
          fi
        '';
      };
  };
}
