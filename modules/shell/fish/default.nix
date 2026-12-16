{
  flake.homeModules.fish =
    { lib, config, ... }:
    let
      functions = [
        "activate"
        "dependabot"
        "desktop"
        "gbn"
        "ghpr"
        "ghr"
        "prc"
        "prm"
        "prms"
        "whoami"
      ];
    in
    {
      # TODO: custom.enable.fish
      options.custom = {
        fish = lib.mkOption {
          type = lib.types.bool;
          default = true;
        };
      };

      config =
        let
          cfg = config.custom;

          configFiles = builtins.listToAttrs (
            map (name: {
              name = "fish/functions/${name}.fish";
              value = {
                source = ./. + "/functions/${name}.fish";
              };
            }) functions
          );
        in
        lib.mkIf cfg.fish {
          programs.fish = {
            enable = true;
            generateCompletions = true;
            preferAbbrs = true;
            shellAbbrs = {
              copy = "fish_clipboard_copy";
              # ls
              ls = "ls -l";
              lsa = "ls -la";
              # pnpm
              pn = "pnpm";
              # functions
              ghrip = "ghr intility procurement";
            };
            shellInit = ''
              # fix paths
              if test -d /run/system-manager/sw/bin
                fish_add_path /run/system-manager/sw/bin
              end

              if test -d /etc/profiles/per-user/$USER/bin
                fish_add_path /etc/profiles/per-user/$USER/bin
              end

              if test -d /run/wrappers/bin
                fish_add_path /run/wrappers/bin
              end

              if test -d /run/system-manager/sw/share
                set -gx XDG_DATA_DIRS "/run/system-manager/sw/share:$XDG_DATA_DIRS"
              end

              if test -d /etc/profiles/per-user/$USER/share
                set -gx XDG_DATA_DIRS "/etc/profiles/per-user/$USER/share:$XDG_DATA_DIRS"
              end

              if test -d /usr/share/glib-2.0/schemas
                set -gx XDG_DATA_DIRS "$XDG_DATA_DIRS:/usr/share/glib-2.0/schemas"
              end

              if test -d /home/$USER/.local/share
                set -gx XDG_DATA_DIRS "$XDG_DATA_DIRS:/home/$USER/.local/share"
              end
            '';
            shellInitLast = "";
            loginShellInit = "";
            interactiveShellInit = ''
              # disable welcome message
              set -g fish_greeting

              # override command-not-found
              function fish_command_not_found
                  __fish_default_command_not_found_handler $argv
              end
            '';
          };

          home.shell.enableFishIntegration = true;

          xdg.configFile = lib.mkMerge [
            (lib.mkIf (cfg.repo == "") configFiles)
          ];

          # TODO: for each
          home.activation.fish = lib.mkAfter ''
            if [[ -n "${cfg.repo}" ]]; then
              mkdir -p "$HOME/.config/fish"
              mkdir -p "$HOME/.config/functions"

              ln -sf "${cfg.repo}/modules/shell/fish/functions/activate.fish" "$HOME/.config/fish/functions/activate.fish"
              ln -sf "${cfg.repo}/modules/shell/fish/functions/dependabot.fish" "$HOME/.config/fish/functions/dependabot.fish"
              ln -sf "${cfg.repo}/modules/shell/fish/functions/desktop.fish" "$HOME/.config/fish/functions/desktop.fish"
              ln -sf "${cfg.repo}/modules/shell/fish/functions/gbn.fish" "$HOME/.config/fish/functions/gbn.fish"
              ln -sf "${cfg.repo}/modules/shell/fish/functions/ghpr.fish" "$HOME/.config/fish/functions/ghpr.fish"
              ln -sf "${cfg.repo}/modules/shell/fish/functions/ghr.fish" "$HOME/.config/fish/functions/ghr.fish"
              ln -sf "${cfg.repo}/modules/shell/fish/functions/prc.fish" "$HOME/.config/fish/functions/prc.fish"
              ln -sf "${cfg.repo}/modules/shell/fish/functions/prm.fish" "$HOME/.config/fish/functions/prm.fish"
              ln -sf "${cfg.repo}/modules/shell/fish/functions/prms.fish" "$HOME/.config/fish/functions/prms.fish"
              ln -sf "${cfg.repo}/modules/shell/fish/functions/whoami.fish" "$HOME/.config/fish/functions/whoami.fish"
            fi
          '';
        };
    };
}
