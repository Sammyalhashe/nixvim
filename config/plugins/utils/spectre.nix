{
  plugins.spectre = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings.cmd = [ "Spectre" ];
    };
  };

  extraConfigLua = ''
    vim.keymap.set("n", "<leader>rr", "<cmd>Spectre<cr>", { desc = "Replace (Spectre)" })
  '';
}
