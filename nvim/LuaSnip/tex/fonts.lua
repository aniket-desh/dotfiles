local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local fmta = require("luasnip.extras.fmt").fmta

local in_mathzone = function()
    return vim.fn['vimtex#syntax#in_mathzone']() == 1
end

return {
    -- Bold
    s({trig="tbb", dscr="Textbf"},
        fmta("\\textbf{<>}", { i(1) })
    ),

    -- Italic
    s({trig="tii", dscr="Textit"},
        fmta("\\textit{<>}", { i(1) })
    ),

    -- Typewriter
    s({trig="ttt", dscr="Texttt"},
        fmta("\\texttt{<>}", { i(1) })
    ),

    -- Emphasis
    s({trig="emm", dscr="Emph"},
        fmta("\\emph{<>}", { i(1) })
    ),

    -- Underline
    s({trig="ul", dscr="Underline"},
        fmta("\\underline{<>}", { i(1) })
    ),

    -- Small caps
    s({trig="tsc", dscr="Textsc"},
        fmta("\\textsc{<>}", { i(1) })
    ),

    -- Math bold
    s({trig="mbb", dscr="Mathbf", condition=in_mathzone},
        fmta("\\mathbf{<>}", { i(1) })
    ),

    -- Math italic
    s({trig="mit", dscr="Mathit", condition=in_mathzone},
        fmta("\\mathit{<>}", { i(1) })
    ),

    -- Math calligraphic
    s({trig="mcal", dscr="Mathcal", condition=in_mathzone},
        fmta("\\mathcal{<>}", { i(1) })
    ),

    -- Math blackboard bold
    s({trig="mbbbb", dscr="Mathbb", condition=in_mathzone},
        fmta("\\mathbb{<>}", { i(1) })
    ),

    -- Math roman
    s({trig="mrm", dscr="Mathrm", condition=in_mathzone},
        fmta("\\mathrm{<>}", { i(1) })
    ),

    -- Math sans-serif
    s({trig="msf", dscr="Mathsf", condition=in_mathzone},
        fmta("\\mathsf{<>}", { i(1) })
    ),

    -- Math fraktur
    s({trig="mfr", dscr="Mathfrak", condition=in_mathzone},
        fmta("\\mathfrak{<>}", { i(1) })
    ),
}
