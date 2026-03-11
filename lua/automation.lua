
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*",
    callback = function()
        -- Only save if the buffer is modifiable and not read-only
        if vim.bo.modifiable and not vim.bo.readonly then
            vim.cmd("silent! update")
        end
    end,
})
-- Cursor color automation
vim.api.nvim_create_autocmd("ColorScheme", {
    callback = function()
        local bg = vim.opt.background:get()
        if bg == "light" then
            io.write("\027]12;#000000\007")  -- Dark cursor
        else
            io.write("\027]12;#ffffff\007")  -- Light cursor
        end
        io.flush()
    end,
})
