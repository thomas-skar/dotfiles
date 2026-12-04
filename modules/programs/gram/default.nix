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
        gram = lib.mkOption {
          type = lib.types.bool;
          default = true;
        };
      };

      config =
        let
          cfg = config.custom;
        in
        lib.mkIf cfg.gram {
          programs.gram = {
            enable = true;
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
            {
              "gram/settings.jsonc" = {
                enable = cfg.repo == "";
                source = ./settings.jsonc;
                force = true;
              };

              "gram/keymap.jsonc" = {
                enable = cfg.repo == "";
                source = ./keymap.jsonc;
                force = true;
              };
            }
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
              mkdir -p "$HOME/.config/gram"
              ln -sf "${cfg.repo}/modules/programs/gram/settings.jsonc" "$HOME/.config/gram/settings.jsonc"
              ln -sf "${cfg.repo}/modules/programs/gram/keymap.jsonc" "$HOME/.config/gram/keymap.jsonc"
            fi
          '';
        };
    };
}
