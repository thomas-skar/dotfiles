{
  flake.homeModules.k8s = { pkgs, ... }: {
    home.packages = [
      pkgs.kubectl
      pkgs.kustomize
      pkgs.openshift
    ];

    programs.kubeswitch.enable = true;

    programs.k9s = {
      enable = true;
      settings.k9s = {
        noExitOnCtrlC = false;
        portForwardAddress = "127.0.0.1";
        ui.enableMouse = true;
        ui.logoless = true;
        ui.noIcons = false;
        ui.skin = "transparent";
      };
    };

    programs.fish.shellAbbrs = {
      noctx = "oc config unset current-context";
    };

    # https://github.com/derailed/k9s/blob/master/skins/transparent.yaml
    home.file.".config/k9s/skins/transparent.yaml".text = ''
      k9s:
        body:
          bgColor: default
        prompt:
          bgColor: default
        info:
          sectionColor: default
        dialog:
          bgColor: default
          labelFgColor: default
          fieldFgColor: default
        frame:
          crumbs:
            bgColor: default
          title:
            bgColor: default
            counterColor: default
          menu:
            fgColor: default
        views:
          charts:
            bgColor: default
          table:
            bgColor: default
            header:
              fgColor: default
              bgColor: default
          xray:
            bgColor: default
          logs:
            bgColor: default
            indicator:
              bgColor: default
              toggleOnColor: default
              toggleOffColor: default
          yaml:
            colonColor: default
            valueColor: default
    '';
  };
}
