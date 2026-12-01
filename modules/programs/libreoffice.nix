{
  flake.homeModules = {
    /**
      FOSS office programs
    */
    libreoffice = {
      programs.libreoffice = {
        enable = true;
        settings = { };
      };
    };
  };
}
