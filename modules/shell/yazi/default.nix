{
  flake.homeModules.yazi =
    {
      lib,
      pkgs,
      config,
      ...
    }:
    {
      options.custom = {
        yazi = lib.mkOption {
          type = lib.types.bool;
          default = true;
        };
      };
      config =
        let
          cfg = config.custom;
        in
        lib.mkIf cfg.yazi {
          programs.yazi = {
            enable = true;
            enableZshIntegration = config.programs.zsh.enable;
            enableBashIntegration = config.programs.bash.enable;
            enableFishIntegration = config.programs.fish.enable;
            enableNushellIntegration = config.programs.nushell.enable;

            initLua = if cfg.repo == "" then ./init.lua else null;
            shellWrapperName = "yazi";

            extraPackages = [ ];
            plugins = {
              no-status = pkgs.yaziPlugins.no-status;
              full-border = pkgs.yaziPlugins.full-border;
            };
          };

          xdg.configFile = lib.mkMerge [
            (lib.mkIf (cfg.repo == "") {
              "yazi/keymap.toml" = {
                source = ./keymap.toml;
                force = true;
              };
            })
            (lib.mkIf (cfg.repo == "") {
              "yazi/theme.toml" = {
                source = ./theme.toml;
                force = true;
              };
            })
            (lib.mkIf (cfg.repo == "") {
              "yazi/yazi.toml" = {
                source = ./yazi.toml;
                force = true;
              };
            })
          ];

          xdg.desktopEntries.yazi = {
            name = "Yazi File Manager";
            noDisplay = true;
          };

          programs.fish.shellAbbrs = {
            y = "yazi";
          };

          home.activation.yazi = lib.mkAfter ''
            if [[ -n "${cfg.repo}" ]]; then
              mkdir -p "$HOME/.config/yazi"
              ln -sf "${cfg.repo}/modules/shell/yazi/init.lua" "$HOME/.config/yazi/init.lua"
              ln -sf "${cfg.repo}/modules/shell/yazi/keymap.toml" "$HOME/.config/yazi/keymap.toml"
              ln -sf "${cfg.repo}/modules/shell/yazi/theme.toml" "$HOME/.config/yazi/theme.toml"
              ln -sf "${cfg.repo}/modules/shell/yazi/yazi.toml" "$HOME/.config/yazi/yazi.toml"
            fi
          '';
        };
    };
}
