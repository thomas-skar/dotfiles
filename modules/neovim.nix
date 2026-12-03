{ inputs, ... }:
{
  flake.homeModules.neovim = {
    imports = [ inputs.neovim.homeModules.default ];

    neovim = {
      enable = true;
      defaultEditor = true;
      copilot = true;
      symlinkPath = "/home/thomas/code/nvim";
    };

    neovide = {
      enable = true;

      # TODO: check if font package is installed?
      font = "IosevkaCustom Nerd Font";
      guiFont = "IosevkaCustom Nerd Font:h12";
    };
  };
}
