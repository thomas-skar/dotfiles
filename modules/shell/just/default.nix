{ ... }:
{
  flake.modules.homeManager.just =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options = {
        custom.enable.just = lib.mkEnableOption "just";
      };

      config =
        let
          symlinkDirectory = config.custom.settings.symlinkDirectory or "";
        in
        lib.mkIf config.custom.enable.just {
          home.packages = [ pkgs.just ];

          programs.fish.shellAbbrs = lib.mkMerge [
            {
              j = "just";
              jr = "just run";
              jg = "just --global-justfile";
            }
          ];

          # TODO: fish shell init vs session variables

          programs.fish.interactiveShellInit = lib.mkMerge [
            "set -gx JUST_DEFAULT_LIST true"
            "set -gx JUST_ALIAS_STYLE right"
            "set -gx JUST_COLOR auto"
            "set -gx JUST_EXPLAIN true"
            "set -gx JUST_HIGHLIGHT true"
            "set -gx JUST_LIST_HEADING ''"
            "set -gx JUST_LIST_PREFIX '  '"
            "set -gx JUST_NO_CACHE false"
            "set -gx JUST_TIME true"
            "set -gx JUST_TIMESTAMP true"
            "set -gx JUST_UNSTABLE true"
          ];

          home.sessionVariables = lib.mkMerge [
            {
              JUST_DEFAULT_LIST = true;
              JUST_ALIAS_STYLE = "right";
              JUST_COLOR = "auto";
              JUST_EXPLAIN = true;
              JUST_HIGHLIGHT = true;
              JUST_LIST_HEADING = "";
              JUST_LIST_PREFIX = "  ";
              JUST_NO_CACHE = false;
              JUST_TIME = true;
              JUST_TIMESTAMP = true;
              JUST_UNSTABLE = true;
            }
          ];

          home.file = lib.mkMerge [
            {
              ".justfile" = {
                enable = symlinkDirectory == "";
                source = ./justfile;
                force = true;
              };
            }
          ];

          home.activation.just = lib.mkAfter ''
            if [ -n "${symlinkDirectory}" ]; then
              ln -sf "${symlinkDirectory}/modules/shell/just/justfile" "$HOME/.justfile"
            fi
          '';

        };
    };
}
