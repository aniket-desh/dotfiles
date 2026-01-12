-- LaTeX filetype-specific settings

-- Set tab/indent preferences for LaTeX
vim.opt_local.expandtab = true
vim.opt_local.softtabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.textwidth = 80  -- Recommended for LaTeX source files

-- Auto-open PDF in Skim when opening .tex file (if PDF exists)
local function open_pdf_if_exists()
    local tex_file = vim.fn.expand('%:p')
    local pdf_file = vim.fn.fnamemodify(tex_file, ':r') .. '.pdf'

    if vim.fn.filereadable(pdf_file) == 1 then
        -- Use VimTeX's view command which properly handles Skim
        vim.cmd('VimtexView')
    end
end

-- Call after a short delay to ensure VimTeX is loaded
vim.defer_fn(function()
    -- Only auto-open if VimTeX is available
    if vim.fn.exists(':VimtexView') == 2 then
        open_pdf_if_exists()
    end
end, 100)  -- 100ms delay

-- Enable spell checking for LaTeX
vim.opt_local.spell = true
vim.opt_local.spelllang = 'en_us'

-- LaTeX-specific keybindings
local opts = { noremap = true, silent = true, buffer = true }

-- Compile and view
vim.keymap.set('n', '<leader>ll', ':VimtexCompile<CR>', opts)  -- Toggle continuous compilation
vim.keymap.set('n', '<leader>lv', ':VimtexView<CR>', opts)      -- View PDF
vim.keymap.set('n', '<leader>lc', ':VimtexClean<CR>', opts)     -- Clean auxiliary files
vim.keymap.set('n', '<leader>le', ':VimtexErrors<CR>', opts)    -- View errors

-- Table of contents and labels
vim.keymap.set('n', '<leader>lt', ':VimtexTocOpen<CR>', opts)   -- Open table of contents

-- Info
vim.keymap.set('n', '<leader>li', ':VimtexInfo<CR>', opts)      -- View compiler info
