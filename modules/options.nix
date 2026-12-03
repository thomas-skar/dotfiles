{
  flake.homeModules.custom-options = { lib, ... }: {
    options.custom = {
      repo = lib.mkOption {
        type = lib.types.str;
        default = "";
      };
    };
  };
}
