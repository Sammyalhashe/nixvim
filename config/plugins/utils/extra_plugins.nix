# Extra Plugins
# This file is used to load external Neovim plugins that are not currently packaged as NixVim modules.
{ pins, pkgs, ... }:
{
  extraPlugins = [
    pkgs.vimPlugins.plenary-nvim
    {
      optional = true;
      plugin = pkgs.vimUtils.buildVimPlugin {
        pname = "mcphub.nvim";
        version = "unstable-2025-01-31";
        doCheck = false;
        src = pins.mcphub-nvim;
      };
    }
  ];
}
