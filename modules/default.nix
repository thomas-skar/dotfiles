{ self, ... }:
{
  # NOTE: nixos
  flake.modules.nixos.default = { lib, ... }: {
    options = {
      custom.settings = {
        username = lib.mkOption {
          type = lib.types.str;
          default = "";
        };
      };
    };

    imports = with self.modules.nixos; [
      opencode
    ];
  };

  # NOTE: home-manager
  flake.modules.homeManager.default = { lib, ... }: {
    options = {
      custom.repo = lib.mkOption {
        type = lib.types.str;
        default = "";
      };

      custom.settings.symlinkDirectory = lib.mkOption {
        type = lib.types.str;
        default = "";
      };
    };

    imports = with self.modules.homeManager; [
      opencode
      starship
      fzf
      just
      bat
      ripgrep
      dix
      rom
      ghostty
      mise
    ];
  };
}
