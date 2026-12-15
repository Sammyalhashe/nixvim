{ pkgs, ... }:
{
  plugins.spectre = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings.cmd = [ "Spectre" ];
    };
    # Spectre assumes BSD sed on macOS, which GNU sed reads as a missing file named "".
    settings.replace_engine.sed = {
      cmd = "sed";
      args = [
        "-i"
        "-E"
      ];
    };
  };

  # Ahead of the system PATH, so the GNU arguments above meet GNU sed everywhere.
  extraPackages = [ pkgs.gnused ];

  extraConfigLua = ''
    vim.keymap.set("n", "<leader>rr", "<cmd>Spectre<cr>", { desc = "Replace (Spectre)" })
  '';
}
