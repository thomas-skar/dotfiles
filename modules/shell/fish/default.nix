{
  flake.homeModules.fish =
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

      configFiles = builtins.listToAttrs (
        map (name: {
          name = "fish/functions/${name}.fish";
          value = {
            source = ./. + "/functions/${name}.fish";
          };
        }) functions
      );

    in
    {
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
          # disable welcome message
          set -g fish_greeting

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

          # override command-not-found
          function fish_command_not_found
              __fish_default_command_not_found_handler $argv
          end
        '';
        shellInitLast = "";
        loginShellInit = "";
        interactiveShellInit = "";
      };

      xdg.configFile = configFiles;
    };
}
