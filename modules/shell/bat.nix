{
  flake.homeModules.bat = {
    programs.bat = {
      enable = true;
      config = {
        # TODO
      };
    };

    programs.fish.shellAbbrs = {
      cat = "bat --paging=never";
    };

    home.sessionVariables = {
      # BAT_THEME = "";
      # BAT_PAGER = "";
    };
  };
}
