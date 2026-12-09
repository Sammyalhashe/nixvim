_: {
  plugins.leetcode = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings.cmd = [ "Leet" ];
    };
    settings = {
      lang = "python3";
    };
  };

  # leetcode.nvim's setup checks argv and must run before VimEnter.
  extraConfigLua = ''
    if vim.fn.argv(0, -1) == "leetcode.nvim" then
      require("lz.n").trigger_load("leetcode.nvim")
    end
  '';
}
