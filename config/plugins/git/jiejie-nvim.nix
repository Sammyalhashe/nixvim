{ pins, pkgs, ... }:
{
  extraPlugins = with pkgs.vimUtils; [
    (buildVimPlugin {
      pname = "jiejie-nvim";
      version = "2026-04";
      src = pins.jiejie-nvim;
    })

    pkgs.vimPlugins.diffview-nvim
  ];
}
