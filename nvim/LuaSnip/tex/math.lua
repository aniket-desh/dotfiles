local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local fmta = require("luasnip.extras.fmt").fmta

local in_mathzone = function()
    return vim.fn['vimtex#syntax#in_mathzone']() == 1
end

return {
    -- Fraction
    s({trig="ff", dscr="Fraction", snippetType="autosnippet", condition=in_mathzone},
        fmta("\\frac{<>}{<>}", { i(1), i(2) })
    ),

    -- Square root
    s({trig="sq", dscr="Square root", condition=in_mathzone},
        fmta("\\sqrt{<>}", { i(1) })
    ),

    -- Nth root
    s({trig="sr", dscr="Nth root", condition=in_mathzone},
        fmta("\\sqrt[<>]{<>}", { i(1), i(2) })
    ),

    -- Subscript (autosnippet for instant expansion)
    s({trig="__", dscr="Subscript", snippetType="autosnippet", condition=in_mathzone},
        fmta("_{<>}", { i(1) })
    ),

    -- Superscript
    s({trig="^^", dscr="Superscript", snippetType="autosnippet", condition=in_mathzone},
        fmta("^{<>}", { i(1) })
    ),

    -- Sum
    s({trig="sum", dscr="Sum", condition=in_mathzone},
        fmta("\\sum_{<>}^{<>}", { i(1), i(2) })
    ),

    -- Integral
    s({trig="int", dscr="Integral", condition=in_mathzone},
        fmta("\\int_{<>}^{<>}", { i(1), i(2) })
    ),

    -- Limit
    s({trig="lim", dscr="Limit", condition=in_mathzone},
        fmta("\\lim_{<> \\to <>}", { i(1), i(2) })
    ),

    -- Product
    s({trig="prod", dscr="Product", condition=in_mathzone},
        fmta("\\prod_{<>}^{<>}", { i(1), i(2) })
    ),

    -- Inline math
    s({trig="mk", dscr="Inline math"},
        fmta("$<>$", { i(1) })
    ),

    -- Display math
    s({trig="dm", dscr="Display math"},
        fmta([[
            \[
                <>
            \]
        ]], { i(1) })
    ),

    -- Partial derivative
    s({trig="part", dscr="Partial derivative", condition=in_mathzone},
        fmta("\\frac{\\partial <>}{\\partial <>}", { i(1), i(2) })
    ),

    -- Vector
    s({trig="vec", dscr="Vector", condition=in_mathzone},
        fmta("\\vec{<>}", { i(1) })
    ),

    -- Bar (overline)
    s({trig="bar", dscr="Bar", condition=in_mathzone},
        fmta("\\bar{<>}", { i(1) })
    ),

    -- Hat
    s({trig="hat", dscr="Hat", condition=in_mathzone},
        fmta("\\hat{<>}", { i(1) })
    ),
}
