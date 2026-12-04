{
  flake.homeModules.broot =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options.custom = {
        broot = lib.mkOption {
          type = lib.types.bool;
          default = true;
        };
      };

      config =
        let
          cfg = config.custom;
        in
        lib.mkIf cfg.broot {
          programs.broot = {
            enable = true;
            enableZshIntegration = config.programs.zsh.enable;
            enableBashIntegration = config.programs.bash.enable;
            enableFishIntegration = config.programs.fish.enable;
            enableNushellIntegration = config.programs.nushell.enable;
            package = pkgs.broot;
          };

          xdg.configFile = lib.mkMerge [
            {
              "broot/conf.hjson" = {
                enable = cfg.repo == "";
                source = ./conf.hjson;
                force = true;
              };
              "broot/verbs.hjson" = {
                enable = cfg.repo == "";
                source = ./verbs.hjson;
                force = true;
              };
            }
          ];

          home.activation.broot = lib.mkAfter ''
            if [[ -n "${cfg.repo}" ]]; then
              ln -sf "${cfg.repo}/modules/shell/broot/conf.hjson" "$HOME/.config/broot/conf.hjson"
              ln -sf "${cfg.repo}/modules/shell/broot/verbs.hjson" "$HOME/.config/broot/verbs.hjson"
            fi
          '';
        };
    };
}
