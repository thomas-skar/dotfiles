{ inputs, ... }:
{
  flake.nixosModules.home-manager = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      startAsUserService = false;
      backupFileExtension = "bak";
      overwriteBackup = true;
      sharedModules = [
        {
          programs.home-manager.enable = true;
          home.enableNixpkgsReleaseCheck = false;
        }
      ];
    };
  };

}
