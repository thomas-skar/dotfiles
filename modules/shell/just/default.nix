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
