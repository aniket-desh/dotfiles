local is_whitespace = function()
    -- returns true if the character under the cursor is whitespace.
    local col = vim.fn.col('.') - 1
    local line = vim.fn.getline('.')
    local char_under_cursor = string.sub(line, col, col)

    if col == 0 or string.match(char_under_cursor, '%s') then
        return true
    else
        return false
    end
end

local is_comment = function()
    local context = require("cmp.config.context")
    return context.in_treesitter_capture("comment") == true or context.in_syntax_group("Comment")
end

-- LuaSnip setup
local luasnip = require("luasnip")

-- Load snippets from ~/.config/nvim/LuaSnip/
require("luasnip.loaders.from_lua").load({paths = "~/.config/nvim/LuaSnip/"})

-- LuaSnip configuration
luasnip.config.set_config({
    enable_autosnippets = true,
    update_events = "TextChanged,TextChangedI",
})

local cmp = require("cmp")

-- Check if we can jump in LuaSnip
local has_words_before = function()
    local line, col = unpack(vim.api.nvim_win_get_cursor(0))
    return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil
end

cmp.setup({
    enabled = function()
        if is_comment() or is_whitespace() then
            return false
        else
            return true
        end
    end,

    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },

    sources = {
        { name = "nvim_lsp" },
        { name = "luasnip" },
        { name = "buffer" },
        { name = "path", option = {trailing_slash = true } },
    },

    mapping = cmp.mapping.preset.insert({
        ["<CR>"] = cmp.mapping.confirm({ select = true }),

        -- Enhanced Tab mapping for both completion and snippet jumping
        ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()
            elseif has_words_before() then
                cmp.complete()
            else
                fallback()
            end
        end, { "i", "s" }),

        -- Shift-Tab for reverse direction
        ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
                luasnip.jump(-1)
            else
                fallback()
            end
        end, { "i", "s" }),
    }),
})

cmp.setup.cmdline({ '/', '?' }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
      { name = 'buffer' }
    }
})

cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      { name = 'path' }
    }, {
      { name = 'cmdline' }
    }),
    matching = { disallow_symbol_nonprefix_matching = false }
})
