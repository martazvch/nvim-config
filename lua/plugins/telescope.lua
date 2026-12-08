return {
    {
        "nvim-telescope/telescope.nvim",
        branch = "master",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim",     build = "make" },
            { "nvim-telescope/telescope-live-grep-args.nvim", version = "^1.0.0" },
            { "nvim-telescope/telescope-ui-select.nvim" },
            { "LukasPietzschmann/telescope-tabs" },
        },
        config = function()
            local telescope = require("telescope")
            local actions = require("telescope.actions")
            local lga_actions = require("telescope-live-grep-args.actions")
            local themes = require("telescope.themes")

            -- Global dropdown theme config
            local dropdown = themes.get_dropdown({
                previewer = false,
                layout_config = { width = 0.8, height = 0.6 },
            })

            telescope.setup({
                defaults = {
                    file_ignore_patterns = { "zig%-pkg/" },
                    vimgrep_arguments = {
                        "rg",
                        "--color=never",
                        "--no-heading",
                        "--with-filename",
                        "--line-number",
                        "--column",
                        "--smart-case",
                        "--glob=!zig-pkg/**",
                    },
                    mappings = {
                        i = {
                            ["<esc>"] = actions.close,
                            ["<A-h>"] = actions.select_horizontal,
                            ["<A-v>"] = actions.select_vertical,
                            ["<A-k>"] = actions.move_selection_previous,
                            ["<A-j>"] = actions.move_selection_next,
                            ["<C-n>"] = actions.cycle_history_next,
                            ["<C-p>"] = actions.cycle_history_prev,
                            ["<C-y>"] = function(bufnr) actions.preview_scrolling_up(bufnr) end,
                            ["<C-e>"] = function(bufnr) actions.preview_scrolling_down(bufnr) end,
                        },
                    },
                },
                pickers = {
                    find_files = dropdown,
                },
                extensions = {
                    fzf = {
                        fuzzy = true,
                        override_generic_sorter = true,
                        override_file_sorter = true,
                        case_mode = "ignore_case",
                    },
                    live_grep_args = {
                        auto_quoting = true,
                        mappings = {
                            i = {
                                ["<C-k>"] = lga_actions.quote_prompt(),
                                ["<C-i>"] = lga_actions.quote_prompt({ postfix = " --iglob \"" }),
                                ["<C-space>"] = lga_actions.to_fuzzy_refine,
                            },
                        },
                    },
                    ["ui-select"] = dropdown,
                    ["telescope-tabs"] = dropdown,
                },
            })

            -- Load all extensions
            telescope.load_extension("fzf")
            telescope.load_extension("live_grep_args")
            telescope.load_extension("ui-select")
            telescope.load_extension("telescope-tabs")


            -- Keymaps
            local builtin = require("telescope.builtin")
            vim.keymap.set("n", "te", builtin.find_files, {})
            vim.keymap.set("n", "ts", builtin.lsp_document_symbols, {})
            vim.keymap.set("n", "tr", builtin.lsp_references, {})
            vim.keymap.set("n", "tf", builtin.current_buffer_fuzzy_find, {})
            -- Diags of current buffer
            vim.keymap.set("n", "td", function() builtin.diagnostics({ bufnr = 0 }) end, {})
            vim.keymap.set("n", "tz", function()
                builtin.find_files({
                    prompt_title = "Find Zig Files",
                    find_command = { "rg", "--files", "--glob", "*.zig", "--glob", "!zig-pkg/**" },
                })
            end, { desc = "Search only Zig files" })

            vim.keymap.set("n", "tt", telescope.extensions["telescope-tabs"].list_tabs, { desc = "Switch Tabs" })

            ---------------------------
            -- Live grep args extension
            ---------------------------

            -- Whole workspace
            vim.keymap.set("n", "tG", ":lua require('telescope').extensions.live_grep_args.live_grep_args()<CR>")
            -- Current buffer
            vim.keymap.set(
                "n", "tg",
                ":lua require('telescope').extensions.live_grep_args.live_grep_args({ search_dirs = { vim.fn.expand('%:p') } })<CR>"
            )

            local lgas = require("telescope-live-grep-args.shortcuts")
            vim.keymap.set("n", "tuG", lgas.grep_word_under_cursor)
            vim.keymap.set("v", "tuG", lgas.grep_visual_selection)
            vim.keymap.set("n", "tug", lgas.grep_word_under_cursor_current_buffer)
            vim.keymap.set("v", "tug", lgas.grep_word_visual_selection_current_buffer)
        end,
    },
}
