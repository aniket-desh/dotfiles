-- Skim PDF viewer configuration for macOS
vim.g.vimtex_view_method = 'skim'
vim.g.vimtex_view_skim_sync = 1  -- Enable forward search (source to PDF)
vim.g.vimtex_view_skim_activate = 1  -- Focus Skim after compilation
vim.g.vimtex_view_skim_reading_bar = 0  -- Disable reading bar (for cleaner view)

-- Compiler configuration
vim.g.vimtex_compiler_method = 'latexmk'
vim.g.vimtex_compiler_latexmk = {
    build_dir = '',
    callback = 1,
    continuous = 1,  -- Auto-recompile on save
    executable = 'latexmk',
    options = {
        '-pdf',
        '-shell-escape',
        '-interaction=nonstopmode',
        '-synctex=1',
    },
}

-- Enable quickfix auto-open on warnings/errors
vim.g.vimtex_quickfix_mode = 2

-- Disable overfull/underfull warnings (they can be noisy)
vim.g.vimtex_quickfix_ignore_filters = {
    'Underfull',
    'Overfull',
}
