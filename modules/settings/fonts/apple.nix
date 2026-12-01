{ withSystem, ... }:
{
  flake.homeModules = {
    /**
      sf-pro font from apple-fonts overlay
    */
    fonts-apple = withSystem "x86_64-linux" (
      { pkgs, ... }: {
        home.packages = [ pkgs.sf-pro ];
      }
    );
  };
}
