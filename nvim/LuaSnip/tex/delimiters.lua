local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local fmta = require("luasnip.extras.fmt").fmta

local in_mathzone = function()
    return vim.fn['vimtex#syntax#in_mathzone']() == 1
end

return {
    -- Auto-closing parentheses
    s({trig="%(%)%", dscr="Auto-closing parentheses", snippetType="autosnippet", condition=in_mathzone, regTrig=true},
        fmta("\\left( <> \\right)", { i(1) })
    ),

    -- Auto-closing brackets
    s({trig="%[%]", dscr="Auto-closing brackets", snippetType="autosnippet", condition=in_mathzone, regTrig=true},
        fmta("\\left[ <> \\right]", { i(1) })
    ),

    -- Auto-closing braces
    s({trig="%{%}", dscr="Auto-closing braces", snippetType="autosnippet", condition=in_mathzone, regTrig=true},
        fmta("\\left\\{ <> \\right\\}", { i(1) })
    ),

    -- Angle brackets
    s({trig="<>", dscr="Angle brackets", condition=in_mathzone},
        fmta("\\langle <> \\rangle", { i(1) })
    ),

    -- Absolute value
    s({trig="||", dscr="Absolute value", condition=in_mathzone},
        fmta("\\left| <> \\right|", { i(1) })
    ),

    -- Norm
    s({trig="norm", dscr="Norm", condition=in_mathzone},
        fmta("\\left\\| <> \\right\\|", { i(1) })
    ),

    -- Ceiling
    s({trig="ceil", dscr="Ceiling", condition=in_mathzone},
        fmta("\\left\\lceil <> \\right\\rceil", { i(1) })
    ),

    -- Floor
    s({trig="floor", dscr="Floor", condition=in_mathzone},
        fmta("\\left\\lfloor <> \\right\\rfloor", { i(1) })
    ),
}
