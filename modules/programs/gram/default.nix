# DOCS: https://gram-editor.com/docs/configuring-gram/
{
  flake.homeModules.gram =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options.custom = {
        repo = lib.mkOption {
          type = lib.types.str;
          default = "";
        };

        gram = {
          enable = lib.mkOption {
            type = lib.types.bool;
            default = true;
          };
        };
      };

      config =
        let
          cfg = config.custom;
        in
        {
          programs.gram = {
            enable = cfg.gram.enable;
            extraPackages = [
              # language servers, formatters, etc
              pkgs.nil
              pkgs.nixd
              pkgs.nixfmt
              pkgs.taplo
              pkgs.tombi
              pkgs.oxfmt
              pkgs.stylua
              pkgs.lemminx
              pkgs.just-lsp
              pkgs.fish-lsp
              pkgs.prettier
              pkgs.prettierd
              pkgs.alejandra
              pkgs.xmlstarlet
              pkgs.shellcheck
              pkgs.lua-language-server
              pkgs.yaml-language-server
              pkgs.bash-language-server
              pkgs.vscode-langservers-extracted
              # dependencies
              pkgs.gcc
              pkgs.rustc
              pkgs.cargo
              pkgs.rustup
            ];
          };

          xdg.configFile = lib.mkMerge [
            (lib.mkIf (cfg.repo != "") {
              "gram/settings.jsonc".source = ./settings.jsonc;
            })
            (lib.mkIf (cfg.repo != "") {
              "gram/keymap.jsonc".source = ./keymap.jsonc;
            })
          ];

          xdg.desktopEntries."app.liten.Gram" = {
            type = "Application";
            name = "Gram";
            exec = "gram %U";
            icon = "zed"; # <--
            categories = [
              "Development"
              "TextEditor"
              "IDE"
            ];
            mimeType = [
              "text/plain"
              "application/x-zerosize"
              "x-scheme-handler/gram"
            ];
            startupNotify = true;
            settings = {
              StartupWMClass = "app.liten.Gram";
            };
          };

          home.activation.gram = lib.mkAfter ''
            if [[ -n "${cfg.repo}" ]]; then
              ln -sf "${cfg.repo}/modules/programs/gram/settings.jsonc" "$HOME/.config/gram/settings.jsonc"
              ln -sf "${cfg.repo}/modules/programs/gram/keymap.jsonc" "$HOME/.config/gram/keymap.jsonc"
            fi
          '';

        };
    };
}
