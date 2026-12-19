local M = {}

function M.get(c, opts)
  local italic_comments = opts.italic_comments ~= false

  return {
    Comment = { fg = c.comment, italic = italic_comments },
    SpecialComment = { fg = c.comment, italic = italic_comments },

    Constant = { fg = c.violet, italic = true },
    String = { fg = c.yellow },
    Character = { fg = c.yellow },
    Number = { fg = c.orange },
    Boolean = { fg = c.orange },
    Float = { fg = c.orange },

    Identifier = { fg = c.fg },
    Function = { fg = c.emerald },

    Statement = { fg = c.rose },
    Conditional = { fg = c.rose },
    Repeat = { fg = c.rose },
    Label = { fg = c.cyan },
    Operator = { fg = c.fg },
    Keyword = { fg = c.rose },
    Exception = { fg = c.rose },

    PreProc = { fg = c.rose },
    Include = { fg = c.rose },
    Define = { fg = c.rose },
    Macro = { fg = c.rose },
    PreCondit = { fg = c.rose },

    Type = { fg = c.blue },
    StorageClass = { fg = c.rose },
    Structure = { fg = c.blue },
    Typedef = { fg = c.blue },

    Special = { fg = c.cyan },
    SpecialChar = { fg = c.cyan },
    Tag = { fg = c.cyan },
    Delimiter = { fg = c.fg },
    Debug = { fg = c.red },

    Underlined = { fg = c.blue, underline = true },
    Ignore = { fg = c.muted },
    Error = { fg = c.red },
    Todo = { fg = c.base, bg = c.yellow, bold = true },

    diffAdded = { fg = c.success },
    diffRemoved = { fg = c.danger },
    diffChanged = { fg = c.warning },
    diffOldFile = { fg = c.danger },
    diffNewFile = { fg = c.success },
    diffFile = { fg = c.blue },
    diffLine = { fg = c.comment },
    diffIndexLine = { fg = c.cyan },
  }
end

return M
