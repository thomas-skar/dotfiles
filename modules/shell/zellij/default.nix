{
  flake.homeModules.zellij =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options.custom = {
        zellij = lib.mkOption {
          type = lib.types.bool;
          default = true;
        };
      };

      config =
        let
          cfg = config.custom;
        in
        lib.mkIf cfg.zellij {
          programs.zellij = {
            enable = true;
            enableZshIntegration = config.programs.zsh.enable;
            enableBashIntegration = config.programs.bash.enable;
            enableFishIntegration = config.programs.fish.enable;
            plugins = [
              pkgs.zellijPlugins.zjstatus
              pkgs.zellijPlugins.zjframes
            ];
          };

          xdg.configFile = lib.mkMerge [
            {
              "zellij/config.kdl" = {
                enable = cfg.repo == "";
                source = ./config.kdl;
                force = true;
              };
              "zellij/layouts/custom.kdl" = {
                enable = cfg.repo == "";
                source = ./layout.kdl;
                force = true;
              };
            }
          ];

          home.activation.zellij = lib.mkAfter ''
            if [[ -n "${cfg.repo}" ]]; then
              mkdir -p "$HOME/.config/zellij"
              ln -sf "${cfg.repo}/modules/shell/zellij/config.kdl" "$HOME/.config/zellij/config.kdl"

              mkdir -p "$HOME/.config/zellij/layouts"
              ln -sf "${cfg.repo}/modules/shell/zellij/layout.kdl" "$HOME/.config/zellij/layouts/custom.kdl"
            fi
          '';
        };
    };
}
