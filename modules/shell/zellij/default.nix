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
            enableBashIntegration = false;
            enableFishIntegration = false;
            enableZshIntegration = false;
            plugins = [
              pkgs.zellijPlugins.zjstatus
              pkgs.zellijPlugins.zjframes
            ];
            layouts = {
              custom = ./layout.kdl; # TODO: symlink
            };
          };

          xdg.configFile = lib.mkMerge [
            {
              "zellij/config.kdl" = {
                enable = cfg.repo == "";
                source = ./config.kdl;
                force = true;
              };
            }
          ];

          programs.fish.shellAbbrs = {
            ze = "zellij";
            tm = "zellij";
            tmux = "zellij";
          };

          home.activation.zellij = lib.mkAfter ''
            if [[ -n "${cfg.repo}" ]]; then
              mkdir -p "$HOME/.config/zellij"
              ln -sf "${cfg.repo}/modules/shell/zellij/config.kdl" "$HOME/.config/zellij/config.kdl"
            fi
          '';
        };
    };
}
