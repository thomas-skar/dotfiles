{
  flake.homeModules = {
    /**
      Argo CD CLI
    */
    argo = { pkgs, ... }: {
      home.packages = [ pkgs.argocd ];

      programs.fish.shellAbbrs = {
        argo = "argocd";
      };
    };

    /**
      Argo CD TUI
    */
    argonaut = { pkgs, ... }: {
      home.packages = [ pkgs.argonaut ];
    };
  };
}
