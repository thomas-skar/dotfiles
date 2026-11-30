{
  flake.homeModules.system-config-printer = { pkgs, ... }: {
    home.packages = [ pkgs.system-config-printer ];
  };
}
