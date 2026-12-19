local M = {}

function M.get(c, opts)
  local italic_comments = opts.italic_comments ~= false

  return {
    ["@comment"] = { fg = c.comment, italic = italic_comments },
    ["@comment.documentation"] = { fg = c.comment, italic = italic_comments },
    ["@comment.error"] = { fg = c.danger, italic = italic_comments },
    ["@comment.warning"] = { fg = c.warning, italic = italic_comments },
    ["@comment.todo"] = { fg = c.yellow, italic = italic_comments, bold = true },
    ["@comment.note"] = { fg = c.blue, italic = italic_comments },

    ["@keyword"] = { fg = c.rose },
    ["@keyword.coroutine"] = { fg = c.rose },
    ["@keyword.function"] = { fg = c.rose },
    ["@keyword.operator"] = { fg = c.rose },
    ["@keyword.import"] = { fg = c.rose },
    ["@keyword.type"] = { fg = c.rose },
    ["@keyword.modifier"] = { fg = c.rose },
    ["@keyword.repeat"] = { fg = c.rose },
    ["@keyword.return"] = { fg = c.rose },
    ["@keyword.debug"] = { fg = c.rose },
    ["@keyword.exception"] = { fg = c.rose },
    ["@keyword.conditional"] = { fg = c.rose },
    ["@keyword.conditional.ternary"] = { fg = c.rose },
    ["@keyword.directive"] = { fg = c.rose },
    ["@keyword.directive.define"] = { fg = c.rose },

    ["@function"] = { fg = c.emerald },
    ["@function.builtin"] = { fg = c.cyan },
    ["@function.call"] = { fg = c.emerald },
    ["@function.macro"] = { fg = c.emerald },
    ["@function.method"] = { fg = c.emerald },
    ["@function.method.call"] = { fg = c.emerald },
    ["@constructor"] = { fg = c.blue },

    ["@type"] = { fg = c.blue },
    ["@type.builtin"] = { fg = c.cyan },
    ["@type.definition"] = { fg = c.blue },
    ["@type.qualifier"] = { fg = c.rose },

    ["@string"] = { fg = c.yellow },
    ["@string.documentation"] = { fg = c.yellow },
    ["@string.regexp"] = { fg = c.cyan },
    ["@string.escape"] = { fg = c.cyan },
    ["@string.special"] = { fg = c.cyan },
    ["@string.special.symbol"] = { fg = c.violet, italic = true },
    ["@string.special.url"] = { fg = c.blue, underline = true },
    ["@string.special.path"] = { fg = c.yellow },
    ["@character"] = { fg = c.yellow },
    ["@character.special"] = { fg = c.cyan },

    ["@number"] = { fg = c.orange },
    ["@number.float"] = { fg = c.orange },
    ["@boolean"] = { fg = c.orange },

    ["@constant"] = { fg = c.violet, italic = true },
    ["@constant.builtin"] = { fg = c.orange },
    ["@constant.macro"] = { fg = c.violet, italic = true },

    ["@variable"] = { fg = c.fg },
    ["@variable.builtin"] = { fg = c.violet, italic = true },
    ["@variable.parameter"] = { fg = c.orange, italic = true },
    ["@variable.parameter.builtin"] = { fg = c.orange, italic = true },
    ["@variable.member"] = { fg = c.fg },

    ["@property"] = { fg = c.fg },
    ["@attribute"] = { fg = c.cyan },
    ["@attribute.builtin"] = { fg = c.cyan },
    ["@label"] = { fg = c.cyan },
    ["@module"] = { fg = c.fg },
    ["@module.builtin"] = { fg = c.cyan },

    ["@operator"] = { fg = c.fg },
    ["@punctuation"] = { fg = c.fg },
    ["@punctuation.delimiter"] = { fg = c.fg },
    ["@punctuation.bracket"] = { fg = c.fg },
    ["@punctuation.special"] = { fg = c.rose },

    ["@tag"] = { fg = c.cyan },
    ["@tag.builtin"] = { fg = c.cyan },
    ["@tag.attribute"] = { fg = c.cyan },
    ["@tag.delimiter"] = { fg = c.fg },

    ["@markup.strong"] = { fg = c.fg, bold = true },
    ["@markup.italic"] = { fg = c.fg, italic = true },
    ["@markup.strikethrough"] = { fg = c.fg2, strikethrough = true },
    ["@markup.underline"] = { fg = c.fg, underline = true },
    ["@markup.heading"] = { fg = c.blue, bold = true },
    ["@markup.heading.1"] = { fg = c.blue, bold = true },
    ["@markup.heading.2"] = { fg = c.blue, bold = true },
    ["@markup.heading.3"] = { fg = c.blue, bold = true },
    ["@markup.heading.4"] = { fg = c.blue, bold = true },
    ["@markup.heading.5"] = { fg = c.blue, bold = true },
    ["@markup.heading.6"] = { fg = c.blue, bold = true },
    ["@markup.quote"] = { fg = c.comment, italic = italic_comments },
    ["@markup.math"] = { fg = c.orange },
    ["@markup.link"] = { fg = c.blue },
    ["@markup.link.label"] = { fg = c.blue },
    ["@markup.link.url"] = { fg = c.blue, underline = true },
    ["@markup.raw"] = { fg = c.yellow },
    ["@markup.raw.block"] = { fg = c.yellow },
    ["@markup.list"] = { fg = c.rose },
    ["@markup.list.checked"] = { fg = c.success },
    ["@markup.list.unchecked"] = { fg = c.muted },

    ["@diff.plus"] = { fg = c.success },
    ["@diff.minus"] = { fg = c.danger },
    ["@diff.delta"] = { fg = c.warning },

    ["@error"] = { fg = c.red },
  }
end

return M
