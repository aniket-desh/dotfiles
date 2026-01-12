local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local d = ls.dynamic_node
local r = ls.restore_node
local fmta = require("luasnip.extras.fmt").fmta
local rep = require("luasnip.extras").rep

-- Math context detection using VimTeX
local in_mathzone = function()
    return vim.fn['vimtex#syntax#in_mathzone']() == 1
end

local in_text = function()
    return not in_mathzone()
end

return {
    -- Equation environment
    s({trig="eq", dscr="Equation environment"},
        fmta([[
            \begin{equation*}
                <>
            \end{equation*}
        ]], { i(1) })
    ),

    -- Equation with label
    s({trig="eql", dscr="Equation with label"},
        fmta([[
            \begin{equation}
                <>
                \label{eq:<>}
            \end{equation}
        ]], { i(1), i(2) })
    ),

    -- Align environment
    s({trig="ali", dscr="Align environment"},
        fmta([[
            \begin{align*}
                <>
            \end{align*}
        ]], { i(1) })
    ),

    -- Align with label
    s({trig="alil", dscr="Align with label"},
        fmta([[
            \begin{align}
                <>
                \label{eq:<>}
            \end{align}
        ]], { i(1), i(2) })
    ),

    -- Cases environment
    s({trig="cases", dscr="Cases environment", condition=in_mathzone},
        fmta([[
            \begin{cases}
                <> & <> \\
                <> & <>
            \end{cases}
        ]], { i(1), i(2), i(3), i(4) })
    ),

    -- Pmatrix
    s({trig="pmat", dscr="Pmatrix", condition=in_mathzone},
        fmta([[
            \begin{pmatrix}
                <>
            \end{pmatrix}
        ]], { i(1) })
    ),

    -- Bmatrix
    s({trig="bmat", dscr="Bmatrix", condition=in_mathzone},
        fmta([[
            \begin{bmatrix}
                <>
            \end{bmatrix}
        ]], { i(1) })
    ),

    -- Vmatrix (determinant)
    s({trig="vmat", dscr="Vmatrix", condition=in_mathzone},
        fmta([[
            \begin{vmatrix}
                <>
            \end{vmatrix}
        ]], { i(1) })
    ),

    -- Figure environment
    s({trig="fig", dscr="Figure environment"},
        fmta([[
            \begin{figure}[<>]
                \centering
                \includegraphics[width=<>\textwidth]{<>}
                \caption{<>}
                \label{fig:<>}
            \end{figure}
        ]], { i(1, "htbp"), i(2, "0.8"), i(3), i(4), i(5) })
    ),

    -- Itemize
    s({trig="item", dscr="Itemize environment"},
        fmta([[
            \begin{itemize}
                \item <>
            \end{itemize}
        ]], { i(1) })
    ),

    -- Enumerate
    s({trig="enum", dscr="Enumerate environment"},
        fmta([[
            \begin{enumerate}
                \item <>
            \end{enumerate}
        ]], { i(1) })
    ),

    -- Description
    s({trig="desc", dscr="Description environment"},
        fmta([[
            \begin{description}
                \item[<>] <>
            \end{description}
        ]], { i(1), i(2) })
    ),

    -- Table
    s({trig="table", dscr="Table environment"},
        fmta([[
            \begin{table}[<>]
                \centering
                \begin{tabular}{<>}
                    <>
                \end{tabular}
                \caption{<>}
                \label{tab:<>}
            \end{table}
        ]], { i(1, "htbp"), i(2), i(3), i(4), i(5) })
    ),

    -- Center
    s({trig="center", dscr="Center environment"},
        fmta([[
            \begin{center}
                <>
            \end{center}
        ]], { i(1) })
    ),

    -- Quote
    s({trig="quote", dscr="Quote environment"},
        fmta([[
            \begin{quote}
                <>
            \end{quote}
        ]], { i(1) })
    ),

    -- Verbatim
    s({trig="verb", dscr="Verbatim environment"},
        fmta([[
            \begin{verbatim}
                <>
            \end{verbatim}
        ]], { i(1) })
    ),
}
