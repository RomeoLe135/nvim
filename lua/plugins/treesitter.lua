return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local parser_languages = {
                lua = true,
                python = true,
                json = true,
                c = true,
            }

            vim.api.nvim_create_autocmd("FileType", {
                callback = function(args)
                    local filetype = vim.bo[args.buf].filetype

                    if parser_languages[filetype] then
                        vim.treesitter.start(args.buf)
                    end
                end,
            })
        end,
    },
}
