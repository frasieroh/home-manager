-- Install folke/lazy.nvim
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--single-branch",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })
end
vim.opt.runtimepath:prepend(lazypath)

-- Set background color for theming plugins
vim.opt.background = "light"

-- Plugins
local plugins = {
    -- LSP and related plugins
    {
        "zenbones-theme/zenbones.nvim",
        dependencies = "rktjmp/lush.nvim",
        priority = 1000,
    },

    {
        "neovim/nvim-lspconfig",
        lazy = false,
        config = function()
            -- Configure LSP keymaps and settings
            vim.api.nvim_create_autocmd('LspAttach', {
                callback = function(args)
                    local opts = { buffer = args.buf, noremap = true, silent = true }
                    -- Already configured via Telescope:
                    -- [ for definitions, ] for references, ' for diagnostics
                    -- = for hover, ff for format
                end,
            })
            vim.lsp.enable('lua_ls')
            vim.lsp.enable('nil_ls')
            vim.lsp.enable('bashls')
            vim.lsp.enable('pyright')
        end,
    },

    {
        'stevearc/oil.nvim',
        opts = {
            view_options = {
                -- Show files and directories that start with "."
                show_hidden = true,
            },
            keymaps = {
                ["g?"] = { "actions.show_help", mode = "n" },
                ["<CR>"] = "actions.select",
                ["<C-s>"] = { "actions.select", opts = { vertical = true } },
                -- ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
                ["<C-t>"] = { "actions.select", opts = { tab = true } },
                ["<C-p>"] = "actions.preview",
                ["<C-c>"] = { "actions.close", mode = "n" },
                -- ["<C-l>"] = "actions.refresh",
                ["-"] = { "actions.parent", mode = "n" },
                ["_"] = { "actions.open_cwd", mode = "n" },
                ["`"] = { "actions.cd", mode = "n" },
                ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
                ["gs"] = { "actions.change_sort", mode = "n" },
                ["gx"] = "actions.open_external",
                ["g."] = { "actions.toggle_hidden", mode = "n" },
                ["g\\"] = { "actions.toggle_trash", mode = "n" },
            },
            use_default_keymaps = false,
        },
        keys = {
            { "~",  "<cmd>vnew<cr><cmd>Oil<cr>" },
            { "`",  "<cmd>Oil<cr>" },
        },
    },

    {
        "christoomey/vim-tmux-navigator",
        cmd = {
            "TmuxNavigateLeft",
            "TmuxNavigateDown",
            "TmuxNavigateUp",
            "TmuxNavigateRight",
            "TmuxNavigatePrevious",
            "TmuxNavigatorProcessList",
        },
        keys = {
            { "<c-h>",  "<cmd><C-U>TmuxNavigateLeft<cr>" },
            { "<c-j>",  "<cmd><C-U>TmuxNavigateDown<cr>" },
            { "<c-k>",  "<cmd><C-U>TmuxNavigateUp<cr>" },
            { "<c-l>",  "<cmd><C-U>TmuxNavigateRight<cr>" },
            { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
        },
    },

    {
        "nvim-telescope/telescope.nvim",
        lazy = true,
        dependencies = { "nvim-lua/plenary.nvim" },
        keys = {
            { "[",     ":Telescope lsp_definitions<CR>",      mode = "n" },
            { "<C-[>", ":Telescope lsp_type_definitions<CR>", mode = "n" },
            { "]",     ":Telescope lsp_references<CR>",       mode = "n" },
            { "'",     ":Telescope diagnostics bufnr=0<CR>",  mode = "n" },
            { "''",    ":Telescope diagnostics<CR>",          mode = "n" },
            { "fg",    ":Telescope live_grep<CR>",            mode = "n" },
            { "tt",    ":Telescope buffers<CR>",              mode = "n" },
        },
        config = function()
            local builtin_config = function(initial_mode)
                return {
                    theme = "ivy",
                    initial_mode = initial_mode,
                }
            end
            require('telescope').setup {
                defaults = require('telescope.themes').get_ivy({
                    initial_mode = "normal",
                }),
                pickers = {
                    live_grep = builtin_config("insert"),
                    lsp_definitions = builtin_config("normal"),
                    lsp_type_definitions = builtin_config("normal"),
                    lsp_references = builtin_config("normal"),
                    diagnostics = builtin_config("normal"),
                    buffers = builtin_config("normal"),
                },
            }
        end,
    },

    {
        "nvim-lualine/lualine.nvim",
        config = function()
            local lualine = require('lualine')
            local custom_zenbones = require('lualine.themes.zenbones')
            for _, mode in ipairs({ 'normal', 'insert', 'visual', 'replace', 'command', 'inactive' }) do
                for _, section in ipairs({ 'a', 'b', 'c', 'x', 'y', 'z' }) do
                    local colors = custom_zenbones[mode][section]
                    if not (colors == nil) then
                        colors.gui = ''
                    end
                end
            end
            lualine.setup {
                options = {
                    theme = custom_zenbones,
                    icons_enabled = false,
                    section_separators = { left = '', right = '' },
                    component_separators = { left = '', right = '' },
                },
                tabline = {
                    lualine_a = { 'tabs' },
                    lualine_z = { 'buffers' },
                },
            }
            lualine.hide {
                places = { 'statusline', 'winbar' },
            }
        end,
    },

    {
        "lukas-reineke/indent-blankline.nvim",
        lazy = true,
        event = { 'BufRead', 'BufNewFile' },
    },

    {
        "frasieroh/thing",
        -- Upstream publishes no tags, so the global version = "*" resolves to nothing.
        version = false,
        -- Needs to be live at VimEnter to discover the repo and the server socket.
        lazy = false,
        -- No opts here: the plugin's own plugin/thing.lua calls setup() with the
        -- defaults before lazy runs config, and setup() ignores a second call.
    },

}

require("lazy").setup(plugins, {
    defaults = {
        -- Automatically use last semantic version
        version = "*",
    }
})

-- Auto-change directory when opening a directory
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function(data)
        local directory = vim.fn.isdirectory(data.file) == 1
        if directory then
            vim.cmd.cd(data.file)
            require("oil").open()
        end
    end,
})

-- Colorscheme
vim.cmd 'colorscheme zenbones'

-- Other settings
vim.opt.nu = true
vim.opt.cursorline = true
vim.opt.tabpagemax = 20
vim.opt.colorcolumn = "100"
vim.opt.showcmd = true
vim.opt.wildmenu = true
vim.opt.hlsearch = true
vim.opt.autoindent = true
vim.opt.termguicolors = true
vim.opt.laststatus = 0
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smarttab = true

-- Other keybindings
vim.keymap.set("n", "<S-h>", ":bp<CR>", { noremap = true })
vim.keymap.set("n", "<S-l>", ":bn<CR>", { noremap = true })
vim.keymap.set("n", "˙", ":tabprevious<CR>", { noremap = true })
vim.keymap.set("n", "¬", ":tabnext<CR>", { noremap = true })
vim.keymap.set("n", "=", vim.lsp.buf.hover, { noremap = true })
vim.keymap.set("n", "ff", vim.lsp.buf.format, { noremap = true })
vim.keymap.set("n", "qq", ":bd<CR>", { noremap = true })
vim.keymap.set("n", ";", function()
    local config = vim.diagnostic.config()
    vim.diagnostic.config({ virtual_text = not config.virtual_text })
end)
