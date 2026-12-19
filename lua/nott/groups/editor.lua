local M = {}

function M.get(c, opts)
  local bg = opts.transparent and "NONE" or c.base
  local chrome_bg = opts.transparent and "NONE" or c.night

  return {
    Normal = { fg = c.fg, bg = bg },
    NormalNC = { fg = c.fg, bg = bg },
    NormalSB = { fg = c.fg2, bg = chrome_bg },
    NormalFloat = { fg = c.fg, bg = c.raised },
    FloatBorder = { fg = c.line, bg = c.raised },
    FloatTitle = { fg = c.fg, bg = c.raised, bold = true },
    FloatFooter = { fg = c.fg2, bg = c.raised },

    Cursor = { fg = c.base, bg = c.core },
    lCursor = { fg = c.base, bg = c.core },
    CursorIM = { fg = c.base, bg = c.core },
    TermCursor = { fg = c.base, bg = c.core },
    TermCursorNC = { fg = c.base, bg = c.muted },

    CursorLine = { bg = c.raised },
    CursorColumn = { bg = c.raised },
    ColorColumn = { bg = c.raised },
    LineNr = { fg = c.muted, bg = bg },
    LineNrAbove = { fg = c.muted, bg = bg },
    LineNrBelow = { fg = c.muted, bg = bg },
    CursorLineNr = { fg = c.fg2, bg = c.raised },
    SignColumn = { fg = c.muted, bg = bg },
    CursorLineSign = { fg = c.fg2, bg = c.raised },
    FoldColumn = { fg = c.muted, bg = bg },
    CursorLineFold = { fg = c.fg2, bg = c.raised },
    Folded = { fg = c.fg2, bg = c.raised },

    Visual = { bg = c.selection },
    VisualNOS = { bg = c.selection },
    Search = { fg = c.fg, bg = c.selection },
    IncSearch = { fg = c.base, bg = c.yellow },
    CurSearch = { fg = c.base, bg = c.yellow },
    Substitute = { fg = c.base, bg = c.red },
    MatchParen = { fg = c.fg, bg = c.selection, bold = true },

    StatusLine = { fg = c.fg, bg = c.night },
    StatusLineNC = { fg = c.fg2, bg = chrome_bg },
    TabLine = { fg = c.fg2, bg = c.night },
    TabLineFill = { bg = chrome_bg },
    TabLineSel = { fg = c.fg, bg = c.base, bold = true },
    WinBar = { fg = c.fg, bg = bg },
    WinBarNC = { fg = c.fg2, bg = bg },
    WinSeparator = { fg = c.line, bg = bg },
    VertSplit = { fg = c.line, bg = bg },

    Pmenu = { fg = c.fg, bg = c.raised },
    PmenuSel = { fg = c.fg, bg = c.selection },
    PmenuSbar = { bg = c.raised },
    PmenuThumb = { bg = c.line },
    PmenuKind = { fg = c.cyan, bg = c.raised },
    PmenuKindSel = { fg = c.cyan, bg = c.selection },
    PmenuExtra = { fg = c.fg2, bg = c.raised },
    PmenuExtraSel = { fg = c.fg2, bg = c.selection },
    WildMenu = { fg = c.fg, bg = c.selection },

    EndOfBuffer = { fg = c.muted, bg = bg },
    NonText = { fg = c.muted },
    Whitespace = { fg = c.muted },
    SpecialKey = { fg = c.muted },
    Conceal = { fg = c.muted },
    Directory = { fg = c.blue },
    Title = { fg = c.blue, bold = true },
    Question = { fg = c.blue },
    MoreMsg = { fg = c.emerald },
    ModeMsg = { fg = c.fg2, bold = true },
    MsgArea = { fg = c.fg, bg = bg },
    MsgSeparator = { fg = c.line, bg = c.night },
    ErrorMsg = { fg = c.danger },
    WarningMsg = { fg = c.warning },
    QuickFixLine = { bg = c.selection },

    SpellBad = { sp = c.danger, undercurl = true },
    SpellCap = { sp = c.warning, undercurl = true },
    SpellLocal = { sp = c.cyan, undercurl = true },
    SpellRare = { sp = c.violet, undercurl = true },

    DiffAdd = { fg = c.success, bg = c.raised },
    DiffChange = { fg = c.warning, bg = c.raised },
    DiffDelete = { fg = c.danger, bg = c.raised },
    DiffText = { fg = c.fg, bg = c.selection },
    Added = { fg = c.success },
    Changed = { fg = c.warning },
    Removed = { fg = c.danger },
  }
end

return M
