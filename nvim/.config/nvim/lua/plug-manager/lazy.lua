local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  {import = 'plugins'}
}, {
  git = {
    -- copilot.lua ships large per-platform binaries/wasm; the default 120s
    -- checkout timeout kills it mid-checkout on slower disks/networks.
    timeout = 300,
  },
})
