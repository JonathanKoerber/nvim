local fn = vim.fn

-- Automatically install packer
local install_path = fn.stdpath("data") .. "/site/pack/packer/start/packer.nvim"
if fn.empty(fn.glob(install_path)) > 0 then
	PACKER_BOOTSTRAP = fn.system({
		"git",
		"clone",
		"--depth",
		"1",
		"https://github.com/wbthomason/packer.nvim",
		install_path,
	})
	print("Installing packer close and reopen Neovim...")
	vim.cmd([[packadd packer.nvim]])
end

-- Autocommand that reloads neovim whenever you save the plugins.lua file
vim.cmd([[
  augroup packer_user_config
    autocmd!
    autocmd BufWritePost plugins.lua source <afile> | PackerSync
  augroup end
]])

-- Use a protected call so we don't error out on first use
local status_ok, packer = pcall(require, "packer")
if not status_ok then
	return
end

-- Have packer use a popup window
packer.init({
	display = {
		open_fn = function()
			return require("packer.util").float({ border = "rounded" })
		end,
	},
})

-- Install your plugins here
return packer.startup(function(use)
	use ("wbthomason/packer.nvim") -- Have packer manage itself	

	-- nvim-web-devicons
	use("nvim-tree/nvim-web-devicons")

	 -- File tree
  	use({
    		"nvim-tree/nvim-tree.lua",
    		requires = { "nvim-tree/nvim-web-devicons" },
    		config = function()
      		require("nvim-tree").setup()
    		end,
 	})

  	--  Bufferline (tabs)
	use({
    		"akinsho/bufferline.nvim",
		tag = "*",
    		requires = "nvim-tree/nvim-web-devicons",
    		config = function()
      		require("bufferline").setup{
                options ={
                    show_buffer_close_icons = true,
                    show_close_icon = true,
                    always_show_bufferline = true,
                },
                highlights = {}
            }
    	end,
  	})

 	-- Telescope (fuzzy find)
  	use({
    		"nvim-telescope/telescope.nvim",
    		tag = "0.1.5",
    	requires = { { "nvim-lua/plenary.nvim" } },
  	})

  	--  Treesitter
  	use({
    		"nvim-treesitter/nvim-treesitter",
		run = ":TSUpdate",
  	})

  	--  LSP
    use("neovim/nvim-lspconfig")        -- LSP client
    use("nvim-lua/plenary.nvim")        -- dependency for null-ls
    use({
        "jose-elias-alvarez/null-ls.nvim",
        requires = { "nvim-lua/plenary.nvim" },
    })

  	--  Lualine (status line)
    use({
        'nvim-lualine/lualine.nvim',
        requires = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            require('lualine').setup({
                options = {
                    icons_enabled = true,
                    theme = 'gruvbox',
                },
            })
        end
    })

    -- Mason: manage LSP, DAP, linters, formatters
    use({
        "williamboman/mason.nvim",
        run = ":MasonUpdate" -- optional but recommended
    })
    use("williamboman/mason-lspconfig.nvim")

    -- Productivty System Plugins
    -- :use 'tools-life/taskwiki'
    use 'vimwiki/vimwiki'
    use 'folke/todo-comments.nvim'

    -- Org-mode alternative
    use 'nvim-orgmode/orgmode'

    -- Which-key for productivity 

    -- Theme
  	use({
    	"catppuccin/nvim",
    	as = "catppuccin",
	})

	if PACKER_BOOTSTRAP then
		require("packer").sync()
	end
end)
