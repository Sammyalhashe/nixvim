{ pins, pkgs, ... }:
{
  extraPlugins = [
    (pkgs.vimUtils.buildVimPlugin {
      pname = "AssemblyForNeovim";
      version = "2026-10-09";
      src = pins.assembly-nvim;
    })
  ];

  # :Asm and <leader>a show the assembly for C, C++ and Rust code
  extraConfigLua = ''
    require("asm").setup()
  '';
}
