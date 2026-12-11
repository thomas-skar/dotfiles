{ self, ... }:
{
  flake.modules.homeManager.fzf = { lib, config, ... }: {
    options = {
      custom.enable.fzf = lib.mkEnableOption "fzf";
    };

    config =
      let
        defaults = "--style full --height 50% --layout reverse --border --padding 1,2 --popup bottom,50% --preview 'fzf-preview {}'  --color 'border:#aaaaaa,label:#cccccc'  --color 'preview-border:#9999cc,preview-label:#ccccff'  --color 'list-border:#669966,list-label:#99cc99'  --color 'input-border:#996666,input-label:#ffcccc'  --color 'header-border:#6699cc,header-label:#99ccff'";
      in
      lib.mkIf config.custom.enable.fzf {
        programs.fzf = {
          enable = true;
          enableBashIntegration = false;
          enableFishIntegration = false;
        };

        home.packages = [
          self.packages."x86_64-linux".fzf-preview
        ];

        # TODO: FZF_DEFAULT_OPTS_FILE=~/.fzfrc ?

        home.sessionVariables = lib.mkMerge [
          { FZF_DEFAULT_OPTS = defaults; }
        ];

        programs.fish.interactiveShellInit = lib.mkMerge [
          ''set -gx FZF_DEFAULT_OPTS "${defaults}"''
        ];
      };
  };
}
