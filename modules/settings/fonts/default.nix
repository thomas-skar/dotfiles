{
  flake.homeModules = {
    /**
      Fonts and font settings
    */
    fonts = { pkgs, ... }: {
      home.packages = [
        pkgs.inter

        pkgs.jetbrains-mono
        pkgs.nerd-fonts.jetbrains-mono

        pkgs.commit-mono
        pkgs.nerd-fonts.commit-mono

        pkgs.fira-code
        pkgs.nerd-fonts.fira-code

        pkgs.nerd-fonts.symbols-only
      ];

      fonts.fontconfig = {
        enable = true;
        hinting = "slight";
        antialiasing = true;
      };
    };
  };
}
