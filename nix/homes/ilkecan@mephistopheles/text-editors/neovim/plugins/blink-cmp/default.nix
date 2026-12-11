# https://github.com/saghen/blink.cmp
{
  lib,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  programs.nvf.settings.vim.autocomplete.blink-cmp = {
    enable = true;

    # https://cmp.saghen.dev/configuration/reference
    setupOpts = {
      keymap = {
        preset = "enter";
        "<C-e>" = lib.mkForce [
          "cancel"
          "fallback"
        ];
      };

      completion = {
        keyword.range = "full";
        trigger.show_on_backspace_in_keyword = true;
        list.selection.preselect = false;
        menu.draw.columns = lib.generators.mkLuaInline ''
          { { 'kind_icon' }, { 'label', 'label_description', gap = 1 }, { 'kind' } }
        '';
        documentation.auto_show = true;
        ghost_text = {
          enabled = true;
          show_without_selection = true;
        };
      };

      signature.enabled = true;
      fuzzy = {
        implementation = "rust";
        sorts = [
          "exact"
          "score"
          "sort_text"
        ];
      };

      cmdline.completion = {
        menu.auto_show = true;
        list.selection.preselect = false;
      };
    };

    friendly-snippets.enable = true; # https://github.com/rafamadriz/friendly-snippets
  };
}
