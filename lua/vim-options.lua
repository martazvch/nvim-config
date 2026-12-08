-- Spaces instead of tabs
vim.cmd("set number relativenumber")
vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set showtabline=0") -- 0: never

vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.opt.smartindent = true
vim.opt.wrap = false
-- Dosen't keep highlight on searched words
vim.opt.hlsearch = false
-- Allow to search like: /vim.in*
vim.opt.incsearch = true
vim.opt.scrolloff = 12
vim.opt.fillchars = "eob: "
-- Allow to copy paste in system clipboard
vim.opt.clipboard = "unnamedplus"
vim.keymap.set("i", "<C-v>", "<C-R>*")

vim.opt.splitbelow = true
vim.opt.splitright = true

-- Use rg when using :grep!
vim.o.grepprg = "rg --vimgrep --no-heading --smart-case"

vim.api.nvim_create_user_command('RGReplace', function(opts)
    local pattern = opts.fargs[1]
    local replacement = opts.fargs[2]
    local path = opts.fargs[3] or '**/*.*'
    -- search with grep
    vim.cmd('grep! ' .. pattern .. ' ' .. path)
    vim.cmd('copen')
    -- replace across quickfix files
    vim.cmd('cfdo %s/' .. pattern .. '/' .. replacement .. '/gc | update')
end, { nargs = '+' })

-- Disables auto-comments
vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        vim.opt_local.formatoptions:remove({ "c", "o", "r" })
    end,
})

-- Keymaps

-- Quick save
vim.keymap.set("n", "<leader>w", ":w<CR>")

-- Smart insert
local function smart_insert()
    local line = vim.api.nvim_get_current_line()
    if line == "" then
        return '"_cc'
    else
        return "i"
    end
end

vim.keymap.set("n", "i", smart_insert, { expr = true })

-- Line concat
vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "L", "kJ")

-- Centered navigation
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Centered go down, go up
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-d>", "<C-d>zz")

-- Paragraph utils from current line
-- Copy paste paragraphe under
vim.keymap.set("n", "cp", "yap}p")
-- Delete paragraphe
vim.keymap.set("n", "dp", "^d}")
-- Copy paragraphe
vim.keymap.set("n", "yp", "^y}")
-- Copy all file
vim.keymap.set("n", "<leader>y", "m`goyG``")

-- Registers
-- Paste without replacing the copy buffer
vim.keymap.set("x", "p", '"_dP')
-- Make 'c' don't replace what you have in clipboard
vim.keymap.set("n", "c", '"_c')
vim.keymap.set("n", "C", '"_C')

-- Select until end of line without \n
vim.keymap.set("n", "v$", "vg_")

-- Select parent/child Tresitter
vim.keymap.set("n", "<M-p>", "viw")
vim.keymap.set("x", "<M-p>", "an", { remap = true })
vim.keymap.set("x", "<M-i>", "in", { remap = true })

-- Inlay hint toggle
vim.keymap.set({ "n", "v" }, "<leader>hi", ":lua vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())<CR>")

-- Switch tabs
vim.keymap.set("n", "to", ":tabe<CR>")
vim.keymap.set("n", "tc", ":tabc<CR>")
vim.keymap.set("n", "tp", ":tabp<CR>")
vim.keymap.set("n", "tn", ":tabn<CR>")

-- Navigation
if vim.loop.os_uname().sysname == "Windows_NT" then
    vim.keymap.set("n", "<C-Left>", "<C-w>h")
    vim.keymap.set("n", "<C-Right>", "<C-w>l")
else
    vim.keymap.set("n", "<M-&>", "<C-w>h")
    vim.keymap.set("n", "<M-é>", "<C-w>l")
    vim.keymap.set("n", "<M-S-&>", "<C-w>H")
    vim.keymap.set("n", "<M-S-é>", "<C-w>L")
    vim.keymap.set("n", "<M-\">", "<C-w>k")
    vim.keymap.set("n", "<M-'>", "<C-w>j")
end

-- Insert new lines
vim.keymap.set({ "n", "v" }, "<M-o>", "m`o<Esc>0D``")
vim.keymap.set({ "n", "v" }, "<M-O>", "m`O<Esc>0D``")

-- Move lines around
vim.keymap.set("n", "<C-j>", ":m .+1<CR>==", { silent = true })
vim.keymap.set("n", "<C-k>", ":m .-2<CR>==", { silent = true })
vim.keymap.set("v", "<C-j>", ":m '>+1<CR>gv=gv", { silent = true })
vim.keymap.set("v", "<C-k>", ":m '<-2<CR>gv=gv", { silent = true })

-- Duplicate lines
vim.keymap.set("n", "<C-S-J>", "m`yyp``j")
vim.keymap.set("n", "<C-S-K>", "m`yyp``")
vim.keymap.set("v", "<C-S-J>", "m`yp``j")
vim.keymap.set("v", "<C-S-K>", "m`yp``")

-- Copies the lines, comment it and paste it under
vim.keymap.set("n", "<leader>p", "m`yyp``gccj", { remap = true })
-- 'x' mode is for visual mode only, 'v' includes select mode
vim.keymap.set('x', '<leader>p', "ypgvgcj", { remap = true })

---------------
-- Replacement
---------------

-- Begin replacement with word under cursor until EOF or whole file
vim.keymap.set("n", "<leader>$", ":,$s/\\<<C-r><C-w>\\>//g<Left><Left>")
vim.keymap.set("n", "<leader>ù", ":%s/\\<<C-r><C-w>\\>//g<Left><Left>")

-- With no word boundary
vim.keymap.set("n", "<leader>b$", ":,$s/<C-r><C-w>//g<Left><Left>")
vim.keymap.set("n", "<leader>bù", ":%s/<C-r><C-w>//g<Left><Left>")


-- Begin replacement in all file with selected text with word boundary
vim.keymap.set("v", "<leader>ù", function()
    -- Yank the selected text (without affecting other yanks) and get it from the unnamed register
    vim.cmd('normal! "vy')
    -- Get the selected text in visual mode
    local selected_text = vim.fn.escape(vim.fn.getreg('"'), "/\\")
    -- Enter command-line mode and pre-fill with search and replace text
    vim.api.nvim_feedkeys(":%s/\\<" .. selected_text .. "\\>/", "n", false)
end, { desc = "Search and replace selected text" })

-- Begin replacement in current to end of file with selected text
vim.keymap.set("v", "<leader>$", function()
    -- Yank the selected text (without affecting other yanks) and get it from the unnamed register
    vim.cmd('normal! "vy')
    -- Get the selected text in visual mode
    local selected_text = vim.fn.escape(vim.fn.getreg('"'), "/\\")
    -- Enter command-line mode and pre-fill with search and replace text
    vim.api.nvim_feedkeys(":,$s/\\<" .. selected_text .. "\\>/", "n", false)
end, { desc = "Search and replace selected text" })


-- Begin replacement in all file with selected text
vim.keymap.set("v", "<leader>bù", function()
    -- Yank the selected text (without affecting other yanks) and get it from the unnamed register
    vim.cmd('normal! "vy')
    -- Get the selected text in visual mode
    local selected_text = vim.fn.escape(vim.fn.getreg('"'), "/\\")
    -- Enter command-line mode and pre-fill with search and replace text
    vim.api.nvim_feedkeys(":%s/" .. selected_text .. "/", "n", false)
end, { desc = "Search and replace selected text" })

-- Begin replacement in current to end of file with selected text
vim.keymap.set("v", "<leader>b$", function()
    -- Yank the selected text (without affecting other yanks) and get it from the unnamed register
    vim.cmd('normal! "vy')
    -- Get the selected text in visual mode
    local selected_text = vim.fn.escape(vim.fn.getreg('"'), "/\\")
    -- Enter command-line mode and pre-fill with search and replace text
    vim.api.nvim_feedkeys(":,$s/" .. selected_text .. "/", "n", false)
end, { desc = "Search and replace selected text" })

-- Goes from: `foo.bar.call(arg)` to `arg`
vim.keymap.set("n", "<leader>df", "df(f)x")


----------
-- Search
----------
-- Start searching with word boundary
if vim.loop.os_uname().sysname == "Windows_NT" then
    vim.keymap.set("n", "<A-/>", "/\\<\\><left><left>")
else
    vim.keymap.set("n", "<S-A-:>", "/\\<\\><left><left>")
end

-- Exit terminal mode
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")

-- Exit insert mode
vim.keymap.set("i", "<M-e>", "<Esc>:w<CR>")
vim.keymap.set("i", "kj", "<Esc>")

-- Create an augroup for the yank highlighting
local augroup = vim.api.nvim_create_augroup("YankHighlight", {})

-- Define the autocmd for highlighting on yank
vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup,
    pattern = "*",
    callback = function()
        vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
    end,
})

-- Set up persistent undo
if vim.fn.has("persistent_undo") == 1 then
    local target_path = vim.fn.expand("~/.config/nvim/undodir")
    if vim.fn.isdirectory(target_path) == 0 then
        vim.fn.mkdir(target_path, "p", 0700)
    end
    vim.opt.undodir = target_path
    vim.opt.undofile = true
end
