vim.keymap.set({ "n", "x" }, "p", "<Plug>(YankyPutAfter)")
vim.keymap.set({ "n", "x" }, "P", "<Plug>(YankyPutBefore)")
vim.keymap.set({ "n", "x" }, "gp", "<Plug>(YankyGPutAfter)")
vim.keymap.set({ "n", "x" }, "gP", "<Plug>(YankyGPutBefore)")

vim.keymap.set("n", "<c-p>", "<Plug>(YankyPreviousEntry)")
vim.keymap.set("n", "<c-n>", "<Plug>(YankyNextEntry)")

-- Allow to not move the cursor
vim.keymap.set({ 'n', 'x' }, 'y', '<Plug>(YankyYank)')

vim.keymap.set("n", "ty", ":Telescope yank_history<CR>")

return {
    "gbprod/yanky.nvim",
    opts = {
        highlight = {
            on_put = false,
            on_yank = false,
            timer = 500,
        },
    },
}
