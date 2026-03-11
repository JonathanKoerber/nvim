-- Mason setup
require("mason").setup()

-- Mason LSP bridge
require("mason-lspconfig").setup {
    ensure_installed = { "lua_ls", "pyright", "gopls", "ts_ls", "clangd" },
    automatic_installation = true,

    -- Define the setup function for each server using the handlers table
    handlers = {
        -- Set a default setup for all servers installed by Mason
        function (server_name)
            require("lspconfig")[server_name].setup {}
        end,

        -- OVERRIDE the default setup for servers that need special settings
        ["lua_ls"] = function ()
            require("lspconfig").lua_ls.setup {
                settings = {
                    Lua = { diagnostics = { globals = {"vim"} } }
                }
            }
        end,
    },
}

