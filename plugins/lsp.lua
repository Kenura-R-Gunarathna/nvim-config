require("mason").setup()
require("mason-lspconfig").setup({
    ensure_installed = {
        "lua_ls",        -- Lua
        "pyright",       -- Python
        "ts_ls",         -- TypeScript/JavaScript
        "html",          -- HTML
        "cssls",         -- CSS
        "jsonls",        -- JSON
        "bashls",        -- Bash/Shell
        "clangd",        -- C/C++
        "gopls",         -- Go
        "rust_analyzer", -- Rust
        "jdtls",         -- Java
        "intelephense",  -- PHP
        "yamlls",        -- YAML
        "dockerls",      -- Dockerfile
    },
    handlers = {
        function(server_name)
            require("lspconfig")[server_name].setup({
                capabilities = require("cmp_nvim_lsp").default_capabilities(),
            })
        end,
    },
})

-- Autocomplete setup
local cmp = require("cmp")
cmp.setup({
    snippet = {
        expand = function(args)
            require("luasnip").lsp_expand(args.body)
        end,
    },
    mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        ["<Tab>"] = cmp.mapping.select_next_item(),
        ["<S-Tab>"] = cmp.mapping.select_prev_item(),
    }),
    sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
    }),
})
