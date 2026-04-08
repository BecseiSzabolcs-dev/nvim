return 
{
    "rose-pine/neovim",
    name = "rose-pine",
    config = function()
        vim.cmd("colorscheme rose-pine")
        
        function ColorMyPencils(color)
            -- Default to 'rose-pine' if no argument is passed
            color = color or 'rose-pine'
        
            -- Set the colorscheme
            vim.cmd.colorscheme(color)
        
            -- Apply transparency highlights
            local highlights = { "Normal", "NormalFloat", "NormalNC", "SignColumn" }
            for _, group in ipairs(highlights) do
            vim.api.nvim_set_hl(0, group, { bg = "none" })
            end
        end

        ColorMyPencils()

    end
}

