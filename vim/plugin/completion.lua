local gh_url = require("common").gh_url
vim.pack.add({
    gh_url("xzbdmw/colorful-menu.nvim"),
    gh_url("saghen/blink.lib"),
    gh_url("saghen/blink.cmp"),
})

-- TODO: Maybe we don't even need blink? https://justinhj.github.io/2026/04/06/refreshing-your-neovim-config-for-0-12-0.html
-- NOTE: Only 4 things stop us from using nvim builtin completions: ghost-text, auto-signature help, typo resistant fuzzy and colorful-menu
vim.o.autocomplete = false

-- NOTE: Moving to v2 means we are currently using the lua implementation of fuzzy finder. There are no tags in v2
--       blink.cmp expects tags here. The commands provided in the documentation build from source.

vim.api.nvim_create_autocmd("UIEnter", {
    callback = function()
        vim.schedule(function()
            require("blink.cmp").setup({
                keymap = {
                    preset = "none",
                    ["<Up>"] = { "select_prev", "fallback" },
                    ["<Down>"] = { "select_next", "fallback" },
                    ["<Tab>"] = {
                        "select_next",
                        "snippet_forward",
                        "fallback",
                    },
                    ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
                    ["<Esc>"] = { "hide", "fallback" },
                },
                appearance = {
                    nerd_font_variant = "mono",
                },
                completion = {
                    documentation = { auto_show = false },
                    ghost_text = { enabled = true, show_with_menu = false, show_first_line_only = true },
                    list = { selection = { preselect = false, auto_insert = true } },
                    keyword = { range = "full" },
                    menu = {
                        draw = {
                            columns = {
                                { "kind_icon" },
                                { "label", "label_description", gap = 1 },
                                { "source_name" },
                            },
                            components = {
                                label = {
                                    text = function(ctx)
                                        return require("colorful-menu").blink_components_text(ctx)
                                    end,
                                    highlight = function(ctx)
                                        return require("colorful-menu").blink_components_highlight(ctx)
                                    end,
                                },
                            },

                            treesitter = { "lsp" },
                        },
                    },
                },
                sources = {
                    default = { "lsp", "path", "snippets", "buffer" },
                },
                fuzzy = { implementation = "prefer_rust" },
                signature = { enabled = true, window = { show_documentation = true } },
            })
        end)
    end,
    once = true,
})
