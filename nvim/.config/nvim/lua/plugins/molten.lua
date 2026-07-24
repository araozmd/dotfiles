-- Molten-nvim: Modern Jupyter integration for Neovim
-- Actively maintained fork of magma-nvim with enhanced features
return {
  "benlubas/molten-nvim",
  version = "^1.0.0", -- Use version pinning for stability
  lazy = false, -- Remote plugins must load at startup
  build = ":UpdateRemotePlugins",

  dependencies = {
    "3rd/image.nvim", -- For advanced image rendering
  },

  config = function()
    -- Image rendering configuration
    vim.g.molten_image_provider = "image.nvim"
    vim.g.molten_output_win_max_height = 20
    vim.g.molten_auto_open_output = false

    -- Window configuration
    vim.g.molten_wrap_output = true
    vim.g.molten_virt_text_output = true
    vim.g.molten_virt_lines_off_by_1 = true

    -- Output window styling
    vim.g.molten_output_win_border = { "", "━", "", "" }
    vim.g.molten_output_win_cover_gutter = true
    vim.g.molten_output_show_more = true

    -- Cell markers
    vim.g.molten_auto_open_html_in_browser = false
    vim.g.molten_copy_output = false
    vim.g.molten_enter_output_behavior = "open_and_enter"
  end,

  keys = {
    -- Using <leader>j for Jupyter/Molten
    { "<leader>j", nil, desc = " Jupyter (Molten)" },
    { "<leader>ji", "<cmd>MoltenInit<cr>", desc = " Initialize kernel" },
    { "<leader>je", "<cmd>MoltenEvaluateOperator<cr>", desc = " Evaluate operator" },
    { "<leader>jl", "<cmd>MoltenEvaluateLine<cr>", desc = " Evaluate line" },
    { "<leader>jr", "<cmd>MoltenReevaluateCell<cr>", desc = " Re-evaluate cell" },
    { "<leader>jd", "<cmd>MoltenDelete<cr>", desc = " Delete cell" },
    { "<leader>jo", "<cmd>MoltenShowOutput<cr>", desc = " Show output" },
    { "<leader>jh", "<cmd>MoltenHideOutput<cr>", desc = " Hide output" },
    { "<leader>jc", "<cmd>MoltenEnterOutput<cr>", desc = " Enter output window" },
    { "<leader>jx", "<cmd>MoltenInterrupt<cr>", desc = " Interrupt kernel" },
    { "<leader>jR", "<cmd>MoltenRestart<cr>", desc = " Restart kernel" },
    { "<leader>js", "<cmd>MoltenSave<cr>", desc = " Save outputs to file" },
    { "<leader>jL", "<cmd>MoltenLoad<cr>", desc = " Load outputs from file" },
    { "<leader>jI", "<cmd>MoltenImportOutput<cr>", desc = " Import outputs (.ipynb)" },
    { "<leader>jE", "<cmd>MoltenExportOutput<cr>", desc = " Export outputs (.ipynb)" },

    -- Visual mode mappings
    { "<leader>jv", ":<C-u>MoltenEvaluateVisual<cr>gv", mode = "v", desc = " Execute visual selection" },
    { "<leader>jr", ":<C-u>MoltenReevaluateCell<cr>", mode = "v", desc = " Re-evaluate cell" },
  },
}
