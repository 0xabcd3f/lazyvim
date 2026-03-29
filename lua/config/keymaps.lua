-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

--INSERT MODE
vim.keymap.set("i", "<C-p>", "<Up>", { desc = "Move cursor up" })
vim.keymap.set("i", "<C-n>", "<Down>", { desc = "Move cursor down" })
vim.keymap.set("i", "<C-h>", "<Left>", { desc = "Move cursor left" })
vim.keymap.set("i", "<C-l>", "<Right>", { desc = "Move cursor right" })
