# Neovim as vi/vim and the default editor, with a few beginner-friendly plugins.
{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true; # EDITOR and VISUAL
    viAlias = true;
    vimAlias = true;
    waylandSupport = true; # system clipboard through wl-clipboard
    extraPackages = with pkgs; [
      fzf # fzf-lua
      ripgrep # fzf-lua text search
    ];

    plugins = with pkgs.vimPlugins; [
      which-key-nvim # after a prefix (Space, g, z...), lists what each next key does
      (nvim-treesitter.withPlugins (p: [
        p.nix
        p.lua
        p.bash
        p.python
        p.yaml
        p.json
        p.markdown
      ]))
      gitsigns-nvim # git changes in the gutter
      fzf-lua # fuzzy find files and text
      mini-pairs # auto-close brackets and quotes
      vim-sleuth # match each file's indentation
      lualine-nvim # status line
    ];

    initLua = ''
      vim.g.mapleader = " "
      vim.o.number = true
      vim.o.clipboard = "unnamedplus" -- yank and paste share the system clipboard
      vim.o.ignorecase = true
      vim.o.smartcase = true -- searches become case-sensitive once they contain a capital
      vim.o.undofile = true -- undo history survives closing the file
      vim.o.termguicolors = false -- foot's colours, which follow the Dux theme

      -- nvim-treesitter no longer turns highlighting on itself
      vim.api.nvim_create_autocmd("FileType", {
        callback = function() pcall(vim.treesitter.start) end,
      })

      -- No icon font plugins: keep the plugins from expecting them
      require("which-key").setup({ icons = { mappings = false } })
      require("gitsigns").setup({})
      require("mini.pairs").setup({})
      require("lualine").setup({ options = { theme = "16color", icons_enabled = false } })

      local fzf = require("fzf-lua")
      fzf.setup({ defaults = { file_icons = false, git_icons = false } })
      vim.keymap.set("n", "<leader>f", fzf.files, { desc = "Find file" })
      vim.keymap.set("n", "<leader>/", fzf.live_grep, { desc = "Search text" })
      vim.keymap.set("n", "<leader>b", fzf.buffers, { desc = "Open buffers" })
    '';
  };
}
