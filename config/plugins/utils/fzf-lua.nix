{
  plugins.fzf-lua.enable = true;

  keymaps = [
    {
      mode = "n";
      key = "<leader>fk";
      action = "<cmd>FzfLua keymaps<cr>";
      options.desc = "Find keymap";
    }
  ];
}
