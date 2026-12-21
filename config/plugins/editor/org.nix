{
  config,
  pins,
  pkgs,
  ...
}:
let
  dir = config.nixvim.orgDirectory;
in
{
  extraPlugins = [
    (pkgs.vimUtils.buildVimPlugin {
      pname = "org.nvim";
      version = "unstable-2026-10-04";
      nvimRequireCheck = "org";
      src = pins.org-nvim;
    })
  ];

  extraConfigLua = ''
    require("org").setup({
      org_directory = "${dir}",
      agenda_files = { "${dir}/**/*.org" },
      default_notes_file = "${dir}/refile.org",
    })
  '';
}
