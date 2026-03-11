-- Set Leader Key Navigation
vim.g.mapleader = "  "

-- Telescope keymap (Fuzzy Search)
vim.keymap.set("n", "<leader>ff", ":Telescope find_files<CR>", {noremap = true, silent = true})
vim.keymap.set("n", "<leader>fg", ":Telescope live_grep<CR>", {noremap = true, silent = ture})

-- NvimTree Keymap
vim.keymap.set("n", "<leader>tt", ":NvimTreeToggle<CR>", {noremap = true, silent = true})
vim.keymap.set("n", "<leader>ft", ":NvimTreeFocus<CR>", {noremap = true, silent=true})

-- Bufferline Cycling
vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", {noremap = true, silent = true})
vim.keymap.set("n", "<S-Tab", ":BufferLineCyclePrev<CR>", {noremap = true, silent = true})

-- Close buffer
vim.keymap.set("n", "<leader>c", ":bd<CR>", {noremap=true, silent=true})

-- Window Splits
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", {noremap = true, silent = true})
vim.keymap.set("n", "<leader>sh", ":split<CR>", {noremap = true, silent = true})

--Window Move Use Ctrl + hjkl to move between windows
vim.keymap.set("n", "<C-h>", "<C-w>h", { noremap = true, silent = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { noremap = true, silent = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { noremap = true, silent = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { noremap = true, silent = true })

-- Window Resize
vim.keymap.set("n", "<C-Up>", ":resize -2<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<C-Down>", ":resize +2<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { noremap = true, silent = true })

-- Window Close Current
vim.keymap.set("n", "<leader>sc", ":close<CR>", {noremap = true, silent = true})

-- LSP keymaps
local opts = { noremap=true, silent=true }

-- Go to definition
vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)

-- Go to declaration
vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)

-- Hover for documentation
vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)

-- Show implementations
vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)

-- Show type definition
vim.keymap.set("n", "<leader>td", vim.lsp.buf.type_definition, opts)

-- Show references
vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)

-- Rename symbol
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

-- Code actions (e.g., fix imports, apply quickfix)
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)

-- Diagnostics
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, opts)

-- Format buffer
vim.keymap.set("n", "<leader>f", function() vim.lsp.buf.format({ async = true }) end, opts)

