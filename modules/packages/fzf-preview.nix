{ ... }:
{
  perSystem = { pkgs, ... }: {
    packages.fzf-preview = pkgs.writeShellApplication {
      name = "fzf-preview";

      runtimeInputs = [ pkgs.bat ];

      # based on: https://github.com/junegunn/fzf/blob/master/bin/fzf-preview.sh
      text = builtins.readFile ./fzf-preview.sh;
    };
  };
}
