{
  config,
  lib,
  pins,
  pkgs,
  ...
}:
{
  plugins.octo = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings.cmd = [ "Octo" ];
    };
    # Pinned to pwntester/octo.nvim@5ae580d rather than tracking nixpkgs.
    package = pkgs.vimPlugins.octo-nvim.overrideAttrs (_: {
      name = "vimplugin-octo.nvim-0-unstable-2026-01-22";
      src = pins.octo-nvim;
    });
    settings = {
      picker = "fzf-lua";
      # The thread panel replaces the diff's left pane whenever the cursor lands on a commented line.
      reviews.auto_show_threads = false;
    }
    // lib.optionalAttrs config.nixvim.work {
      github_hostname = "bbgithub.dev.bloomberg.com";
    };
  };

  # octo auto-enables fzf-lua + adds the gh CLI via nixvim `dependencies`.
  # Set explicitly for robustness against future default changes.
  plugins.fzf-lua.enable = true;

  keymaps = [
    {
      mode = "n";
      key = "<leader>op";
      action = "<cmd>Octo pr list<CR>";
      options.desc = "Octo: PR list";
    }
    {
      mode = "n";
      key = "<leader>oi";
      action = "<cmd>Octo issue list<CR>";
      options.desc = "Octo: Issue list";
    }
    {
      mode = "n";
      key = "<leader>or";
      action = "<cmd>Octo review start<CR>";
      options.desc = "Octo: Review start";
    }
    {
      mode = "n";
      key = "<leader>oo";
      action = "<cmd>Octo actions<CR>";
      options.desc = "Octo: Actions";
    }
  ];
}
