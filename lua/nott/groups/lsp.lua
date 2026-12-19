local M = {}

function M.get(c, opts)
  local italic_comments = opts.italic_comments ~= false

  return {
    DiagnosticError = { fg = c.danger },
    DiagnosticWarn = { fg = c.warning },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.comment },
    DiagnosticOk = { fg = c.success },

    DiagnosticVirtualTextError = { fg = c.danger, bg = c.raised },
    DiagnosticVirtualTextWarn = { fg = c.warning, bg = c.raised },
    DiagnosticVirtualTextInfo = { fg = c.blue, bg = c.raised },
    DiagnosticVirtualTextHint = { fg = c.comment, bg = c.raised },
    DiagnosticVirtualTextOk = { fg = c.success, bg = c.raised },

    DiagnosticUnderlineError = { sp = c.danger, undercurl = true },
    DiagnosticUnderlineWarn = { sp = c.warning, undercurl = true },
    DiagnosticUnderlineInfo = { sp = c.blue, undercurl = true },
    DiagnosticUnderlineHint = { sp = c.comment, undercurl = true },
    DiagnosticUnderlineOk = { sp = c.success, undercurl = true },

    DiagnosticFloatingError = { fg = c.danger, bg = c.raised },
    DiagnosticFloatingWarn = { fg = c.warning, bg = c.raised },
    DiagnosticFloatingInfo = { fg = c.blue, bg = c.raised },
    DiagnosticFloatingHint = { fg = c.comment, bg = c.raised },
    DiagnosticFloatingOk = { fg = c.success, bg = c.raised },

    DiagnosticSignError = { fg = c.danger },
    DiagnosticSignWarn = { fg = c.warning },
    DiagnosticSignInfo = { fg = c.blue },
    DiagnosticSignHint = { fg = c.comment },
    DiagnosticSignOk = { fg = c.success },

    DiagnosticUnnecessary = { fg = c.muted },
    DiagnosticDeprecated = { fg = c.fg2, strikethrough = true },

    LspReferenceText = { bg = c.selection },
    LspReferenceRead = { bg = c.selection },
    LspReferenceWrite = { bg = c.selection },
    LspSignatureActiveParameter = { fg = c.orange, bg = c.selection, italic = true },
    LspInlayHint = { fg = c.comment, italic = italic_comments },
    LspCodeLens = { fg = c.comment, italic = italic_comments },
    LspCodeLensSeparator = { fg = c.muted },

    ["@lsp.type.class"] = { fg = c.blue },
    ["@lsp.type.comment"] = { fg = c.comment, italic = italic_comments },
    ["@lsp.type.decorator"] = { fg = c.cyan },
    ["@lsp.type.enum"] = { fg = c.blue },
    ["@lsp.type.enumMember"] = { fg = c.violet, italic = true },
    ["@lsp.type.event"] = { fg = c.emerald },
    ["@lsp.type.function"] = { fg = c.emerald },
    ["@lsp.type.interface"] = { fg = c.blue },
    ["@lsp.type.keyword"] = { fg = c.rose },
    ["@lsp.type.macro"] = { fg = c.emerald },
    ["@lsp.type.method"] = { fg = c.emerald },
    ["@lsp.type.modifier"] = { fg = c.rose },
    ["@lsp.type.namespace"] = { fg = c.fg },
    ["@lsp.type.number"] = { fg = c.orange },
    ["@lsp.type.operator"] = { fg = c.fg },
    ["@lsp.type.parameter"] = { fg = c.orange, italic = true },
    ["@lsp.type.property"] = { fg = c.fg },
    ["@lsp.type.regexp"] = { fg = c.cyan },
    ["@lsp.type.string"] = { fg = c.yellow },
    ["@lsp.type.struct"] = { fg = c.blue },
    ["@lsp.type.type"] = { fg = c.blue },
    ["@lsp.type.typeParameter"] = { fg = c.violet, italic = true },
    ["@lsp.type.variable"] = { fg = c.fg },

    ["@lsp.mod.abstract"] = { italic = true },
    ["@lsp.mod.async"] = { fg = c.rose },
    ["@lsp.mod.declaration"] = {},
    ["@lsp.mod.defaultLibrary"] = { fg = c.cyan },
    ["@lsp.mod.definition"] = {},
    ["@lsp.mod.deprecated"] = { strikethrough = true },
    ["@lsp.mod.documentation"] = { fg = c.comment, italic = italic_comments },
    ["@lsp.mod.modification"] = {},
    ["@lsp.mod.readonly"] = { fg = c.violet, italic = true },
    ["@lsp.mod.static"] = { italic = true },

    ["@lsp.typemod.class.defaultLibrary"] = { fg = c.cyan },
    ["@lsp.typemod.function.defaultLibrary"] = { fg = c.cyan },
    ["@lsp.typemod.method.defaultLibrary"] = { fg = c.cyan },
    ["@lsp.typemod.type.defaultLibrary"] = { fg = c.cyan },
    ["@lsp.typemod.variable.defaultLibrary"] = { fg = c.violet, italic = true },
    ["@lsp.typemod.variable.readonly"] = { fg = c.violet, italic = true },
    ["@lsp.typemod.variable.static"] = { fg = c.violet, italic = true },
  }
end

return M
