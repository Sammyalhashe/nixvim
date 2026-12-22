{ pkgs, ... }:
{
  # Rocq is deliberately not bundled: projects bring their own via a dev shell,
  # since libraries like QuickChick and VST must match that rocq.
  extraPlugins = [ pkgs.vimPlugins.Coqtail ];

  # The default <leader>c prefix would shadow the Claude Code maps in .v buffers
  globals.coqtail_map_prefix = "<leader>v";
}
