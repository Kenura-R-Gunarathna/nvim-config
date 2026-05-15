return {
    -- Colorscheme
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("catppuccin")
        end,
    },

    -- File explorer
    {
        "nvim-neo-tree/neo-tree.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
        opts = {
            window = { mappings = { ["<rightmouse>"] = "show_help" } },
            filesystem = {
                filtered_items = { visible = true },
                follow_current_file = { enabled = true },
                use_libuv_file_watcher = true,
            }
        }
    },

    -- Fuzzy finder & Search Everywhere
    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-telescope/telescope-ui-select.nvim",
        },
        config = function()
            require("telescope").setup({
                extensions = {
                    ["ui-select"] = {
                        require("telescope.themes").get_dropdown {}
                    }
                }
            })
            require("telescope").load_extension("ui-select")
        end,
    },

    -- Syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        main = "nvim-treesitter",
        opts = {
            ensure_installed = { "lua", "python", "javascript", "typescript", "html", "css", "markdown", "java", "rust", "go", "php", "cpp", "ninja" },
            highlight = { enable = true },
            auto_install = true,
        },
    },

    -- LSP & Mason
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            require("mason").setup()
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls", "pyright", "ts_ls", "jdtls", "rust_analyzer",
                    "gopls", "intelephense", "clangd", "yamlls", "bashls"
                },
                handlers = {
                    function(server_name)
                        require("lspconfig")[server_name].setup({
                            capabilities = require("cmp_nvim_lsp").default_capabilities(),
                        })
                    end,
                },
            })
        end,
    },

    -- Autocompletion
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",
            "rafamadriz/friendly-snippets",
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")
            require("luasnip.loaders.from_vscode").lazy_load()

            cmp.setup({
                snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
                mapping = cmp.mapping.preset.insert({
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),
                    ["<Tab>"] = cmp.mapping.select_next_item(),
                    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "path" },
                }),
            })
        end,
    },

    -- IntelliJ: Refactoring
    {
        "ThePrimeagen/refactoring.nvim",
        dependencies = {
            "lewis6991/async.nvim", -- CRITICAL MISSING DEPENDENCY
            "nvim-lua/plenary.nvim",
            "nvim-treesitter/nvim-treesitter"
        },
        config = true,
    },

    -- IntelliJ: Breadcrumbs (Interactive Winbar)
    {
        "Bekaboo/dropbar.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons", "nvim-telescope/telescope-fzf-native.nvim" }
    },

    -- IntelliJ: Structure Panel
    {
        "stevearc/aerial.nvim",
        opts = {},
        dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    },

    -- IntelliJ: Visual Git Client
    {
        "NeogitOrg/neogit",
        dependencies = { "nvim-lua/plenary.nvim", "sindrets/diffview.nvim", "nvim-telescope/telescope.nvim" },
        config = true,
    },

    -- IntelliJ: Testing UI
    {
        "nvim-neotest/neotest",
        dependencies = {
            "nvim-neotest/nvim-nio",
            "nvim-lua/plenary.nvim",
            "antoinemadec/FixCursorHold.nvim",
            "nvim-treesitter/nvim-treesitter",
            -- Adapters
            "nvim-neotest/neotest-python",
            "nvim-neotest/neotest-jest",
            "rcasia/neotest-java",
            "rouge8/neotest-rust",
            "fredrikaverpil/neotest-golang",
            "olimorris/neotest-phpunit",
        },
        config = function()
            require("neotest").setup({
                adapters = {
                    require("neotest-python"),
                    require("neotest-jest"),
                    require("neotest-java"),
                    require("neotest-rust"),
                    require("neotest-golang"),
                    require("neotest-phpunit"),
                }
            })
        end,
    },

    -- IntelliJ: Task Runner (Build Tools)
    {
        "stevearc/overseer.nvim",
        opts = {
            templates = { "builtin" },
        },
    },

    -- IntelliJ: Global Search & Replace
    { "nvim-pack/nvim-spectre", dependencies = { "nvim-lua/plenary.nvim" } },

    -- Statusline & UI
    { "nvim-lualine/lualine.nvim", config = true },
    { "windwp/nvim-autopairs", event = "InsertEnter", config = true },
    { "lewis6991/gitsigns.nvim", config = true },
    { "numToStr/Comment.nvim", config = true },
    { "folke/which-key.nvim", event = "VeryLazy", opts = {} },
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
        opts = {
            cmdline = { view = "cmdline_popup" },
            popupmenu = { enabled = false },
        },
    },

    -- Markdown
    { "MeanderingProgrammer/render-markdown.nvim", opts = {} },
    { "ellisonleao/glow.nvim", config = true },
    {
        "iamcco/markdown-preview.nvim",
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        ft = { "markdown" },
        build = function() vim.fn["mkdp#util#install"]() end,
    },

    -- Formatting
    {
        "stevearc/conform.nvim",
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    python = { "black" },
                    javascript = { "prettier" },
                    typescript = { "prettier" },
                    lua = { "stylua" },
                    rust = { "rustfmt" },
                    go = { "gofmt" },
                },
                format_on_save = { timeout_ms = 500, lsp_fallback = true },
            })
        end,
    },

    -- Debugging
    {
        "mfussenegger/nvim-dap",
        dependencies = { "rcarriga/nvim-dap-ui", "nvim-neotest/nvim-nio" },
        config = function()
            local dap, dapui = require("dap"), require("dapui")
            dapui.setup()
            dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
            dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
        end,
    },

    -- Floating Terminal
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        opts = {
            open_mapping = [[<C-t>]],
            direction = "float",
            shell = "/usr/bin/fish",
        },
    },

    -- Extra tools
    { "mfussenegger/nvim-jdtls" },
    { "folke/trouble.nvim", opts = {} },
    { "folke/persistence.nvim", opts = {} },
    {
        "Pocco81/auto-save.nvim",
        opts = {
            enabled = true,
            trigger_events = { "InsertLeave", "TextChanged" },
            condition = function(buf)
                local fn = vim.fn
                local utils = require("auto-save.utils.data")
                if fn.getbufvar(buf, "&buftype") ~= "" then return false end
                return true
            end,
            debounce_delay = 1000,
        },
    },

    -- Dashboard
    {
        "nvimdev/dashboard-nvim",
        event = "VimEnter",
        config = function()
            require("dashboard").setup({
                theme = "hyper",
                config = {
                    shortcut = {
                        { desc = "  Find File", group = "Label", action = "Telescope find_files", key = "f" },
                        { desc = "  New File", group = "DiagnosticsHint", action = "enew", key = "e" },
                        { desc = "  Recent", group = "DiagnosticsWarn", action = "Telescope oldfiles", key = "r" },
                        { desc = "  Find Text", group = "DiagnosticsError", action = "Telescope live_grep", key = "g" },
                    },
                },
            })
        end,
    },
}
