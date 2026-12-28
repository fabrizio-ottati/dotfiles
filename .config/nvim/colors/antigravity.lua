-- Antigravity ("Onyx") colorscheme for Neovim 0.12+
-- Extracted from Antigravity 2.0 Onyx UI tokens & Default Dark/Light syntax palettes.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "antigravity"

local is_dark = vim.o.background ~= "light"

local p = is_dark and {
  bg           = "#070708",
  bg_sidebar   = "#111114",
  bg_float     = "#131317",
  bg_line      = "#15151A",
  bg_sel       = "#1F1F24",
  bg_visual    = "#1D2B44",
  bg_search    = "#1F3B6D",
  bg_cursearch = "#2F71E3",
  border       = "#24252A",
  indent       = "#18191E",

  fg           = "#F8F8F2",
  fg_ui        = "#FFFFFF",
  fg_sec       = "#BCBDC6",
  fg_muted     = "#87888F",
  fg_dim       = "#636470",
  punct        = "#BCBDC6",
  operator     = "#F8F8F2",

  primary      = "#2F71E3",
  comment      = "#8292A2",
  keyword      = "#66D9EF",
  func         = "#E6DB74",
  type         = "#60A5FA",
  string       = "#A6E22E",
  prop         = "#F92672",
  const        = "#F92672",
  number       = "#AE81FF",
  special      = "#FD971F",
  code_inline  = "#D7BA7D",

  error        = "#DE5555",
  warn         = "#F3C949",
  info         = "#6A9FCB",
  hint         = "#87888F",
  ok           = "#7AAE66",

  err_bg       = "#241114",
  warn_bg      = "#241F10",
  info_bg      = "#111C26",
  hint_bg      = "#15161B",

  diff_add     = "#12261A",
  diff_del     = "#2B1418",
  diff_change  = "#132038",
  diff_text    = "#1E3660",

  rainbow      = { "#60A5FA", "#FBBF24", "#34D399", "#C084FC", "#FB7185", "#38BDF8" },
  ansi = {
    "#070708", "#DE5555", "#7AAE66", "#E6DB74",
    "#2F71E3", "#C084FC", "#66D9EF", "#BCBDC6",
    "#636470", "#F92672", "#A6E22E", "#FBBF24",
    "#60A5FA", "#AE81FF", "#38BDF8", "#FFFFFF",
  },
} or {
  bg           = "#FFFFFF",
  bg_sidebar   = "#FAFAFA",
  bg_float     = "#F9F9F9",
  bg_line      = "#F4F4F6",
  bg_sel       = "#EAECEF",
  bg_visual    = "#DCE8FA",
  bg_search    = "#CFE2FA",
  bg_cursearch = "#2F75C3",
  border       = "#E2E2E6",
  indent       = "#ECECEF",

  fg           = "#0A0A0C",
  fg_ui        = "#0A0A0C",
  fg_sec       = "#3F3F46",
  fg_muted     = "#71717A",
  fg_dim       = "#8E8E95",
  punct        = "#71717A",
  operator     = "#9A6E3A",

  primary      = "#2F75C3",
  comment      = "#708090",
  keyword      = "#0077AA",
  func         = "#DD4A68",
  type         = "#1D4ED8",
  string       = "#5C8A00",
  prop         = "#990055",
  const        = "#990055",
  number       = "#7E22CE",
  special      = "#B45309",
  code_inline  = "#A31515",

  error        = "#CB3D3D",
  warn         = "#AC830B",
  info         = "#1D588E",
  hint         = "#71717A",
  ok           = "#58983F",

  err_bg       = "#FDEEEE",
  warn_bg      = "#FDF8E8",
  info_bg      = "#EDF5FC",
  hint_bg      = "#F4F4F6",

  diff_add     = "#E8F5E9",
  diff_del     = "#FDECEA",
  diff_change  = "#E8F0FE",
  diff_text    = "#C9DDFC",

  rainbow      = { "#1D4ED8", "#B45309", "#15803D", "#7E22CE", "#BE123C", "#0369A1" },
  ansi = {
    "#0A0A0C", "#CB3D3D", "#58983F", "#AC830B",
    "#2F75C3", "#990055", "#0077AA", "#EAECEF",
    "#71717A", "#DD4A68", "#5C8A00", "#B45309",
    "#1D4ED8", "#7E22CE", "#0369A1", "#FFFFFF",
  },
}

for i, color in ipairs(p.ansi) do
  vim.g["terminal_color_" .. (i - 1)] = color
end

local hl = function(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

-- Editor UI
hl("Normal",         { fg = p.fg, bg = p.bg })
hl("NormalNC",       { fg = p.fg, bg = p.bg })
hl("NormalFloat",    { fg = p.fg, bg = p.bg_float })
hl("FloatBorder",    { fg = p.border, bg = p.bg_float })
hl("FloatTitle",     { fg = p.primary, bg = p.bg_float, bold = true })
hl("Cursor",         { fg = p.bg, bg = p.primary })
hl("lCursor",        { link = "Cursor" })
hl("CursorIM",       { link = "Cursor" })
hl("TermCursor",     { fg = p.bg, bg = p.primary })
hl("CursorLine",     { bg = p.bg_line })
hl("CursorColumn",   { bg = p.bg_line })
hl("ColorColumn",    { bg = p.bg_line })
hl("LineNr",         { fg = p.fg_dim })
hl("CursorLineNr",   { fg = p.fg_ui, bold = true })
hl("SignColumn",     { fg = p.fg_dim, bg = p.bg })
hl("FoldColumn",     { fg = p.fg_dim, bg = p.bg })
hl("Folded",         { fg = p.fg_muted, bg = p.bg_line })
hl("WinSeparator",   { fg = p.border, bg = p.bg })
hl("VertSplit",      { link = "WinSeparator" })
hl("StatusLine",     { fg = p.fg_sec, bg = p.bg_sidebar })
hl("StatusLineNC",   { fg = p.fg_dim, bg = p.bg_sidebar })
hl("WinBar",         { fg = p.fg_sec, bg = p.bg, bold = true })
hl("WinBarNC",       { fg = p.fg_muted, bg = p.bg })
hl("TabLine",        { fg = p.fg_muted, bg = p.bg_sidebar })
hl("TabLineFill",    { bg = p.bg_sidebar })
hl("TabLineSel",     { fg = p.fg_ui, bg = p.bg, bold = true })

-- Selection & Search
hl("Visual",         { bg = p.bg_visual })
hl("VisualNOS",      { bg = p.bg_visual })
hl("Search",         { fg = p.fg_ui, bg = p.bg_search })
hl("IncSearch",      { fg = "#FFFFFF", bg = p.bg_cursearch, bold = true })
hl("CurSearch",      { link = "IncSearch" })
hl("Substitute",     { fg = "#FFFFFF", bg = p.error, bold = true })
hl("MatchParen",     { fg = p.primary, bg = p.bg_sel, bold = true })

-- Popups & Menus
hl("Pmenu",          { fg = p.fg, bg = p.bg_float })
hl("PmenuSel",       { fg = p.fg_ui, bg = p.bg_sel, bold = true })
hl("PmenuKind",      { fg = p.keyword, bg = p.bg_float })
hl("PmenuKindSel",   { fg = p.keyword, bg = p.bg_sel, bold = true })
hl("PmenuExtra",     { fg = p.fg_muted, bg = p.bg_float })
hl("PmenuExtraSel",  { fg = p.fg_sec, bg = p.bg_sel })
hl("PmenuSbar",      { bg = p.bg_sidebar })
hl("PmenuThumb",     { bg = p.border })

-- Misc UI
hl("Directory",      { fg = p.primary, bold = true })
hl("Title",          { fg = p.fg_ui, bold = true })
hl("NonText",        { fg = p.fg_dim })
hl("Whitespace",     { fg = p.indent })
hl("SpecialKey",     { fg = p.fg_dim })
hl("EndOfBuffer",    { fg = p.bg })
hl("Conceal",        { fg = p.fg_muted })
hl("Question",       { fg = p.primary, bold = true })
hl("MoreMsg",        { fg = p.ok, bold = true })
hl("ModeMsg",        { fg = p.fg_sec, bold = true })
hl("WarningMsg",     { fg = p.warn, bold = true })
hl("ErrorMsg",       { fg = p.error, bold = true })
hl("QuickFixLine",   { bg = p.bg_sel, bold = true })

-- Standard Syntax
hl("Comment",        { fg = p.comment, italic = true })
hl("Constant",       { fg = p.const })
hl("String",         { fg = p.string })
hl("Character",      { fg = p.string })
hl("Number",         { fg = p.number })
hl("Boolean",        { fg = p.const })
hl("Float",          { fg = p.number })
hl("Identifier",     { fg = p.fg })
hl("Function",       { fg = p.func })
hl("Statement",      { fg = p.keyword })
hl("Conditional",    { fg = p.keyword })
hl("Repeat",         { fg = p.keyword })
hl("Label",          { fg = p.keyword })
hl("Operator",       { fg = p.operator })
hl("Keyword",        { fg = p.keyword })
hl("Exception",      { fg = p.prop })
hl("PreProc",        { fg = p.keyword })
hl("Include",        { fg = p.keyword })
hl("Define",         { fg = p.keyword })
hl("Macro",          { fg = p.special })
hl("PreCondit",      { fg = p.keyword })
hl("Type",           { fg = p.type })
hl("StorageClass",   { fg = p.keyword })
hl("Structure",      { fg = p.type })
hl("Typedef",        { fg = p.type })
hl("Special",        { fg = p.special })
hl("SpecialChar",    { fg = p.special })
hl("Tag",            { fg = p.prop })
hl("Delimiter",      { fg = p.punct })
hl("SpecialComment", { fg = p.comment, italic = true })
hl("Debug",          { fg = p.warn })
hl("Underlined",     { fg = p.info, underline = true })
hl("Error",          { fg = p.error })
hl("Todo",           { fg = p.bg, bg = p.warn, bold = true })

-- Treesitter (Neovim 0.12+ standard captures)
hl("@variable",                   { fg = p.fg })
hl("@variable.builtin",           { fg = p.const, italic = true })
hl("@variable.parameter",         { fg = p.fg_sec })
hl("@variable.member",            { fg = p.prop })
hl("@constant",                   { fg = p.const })
hl("@constant.builtin",           { fg = p.const })
hl("@constant.macro",             { fg = p.special })
hl("@module",                     { fg = p.type })
hl("@label",                      { fg = p.keyword })
hl("@string",                     { fg = p.string })
hl("@string.regexp",              { fg = p.special })
hl("@string.escape",              { fg = p.special })
hl("@string.special",             { fg = p.special })
hl("@string.special.url",         { fg = p.info, underline = true })
hl("@character",                  { fg = p.string })
hl("@boolean",                    { fg = p.const })
hl("@number",                     { fg = p.number })
hl("@number.float",               { fg = p.number })
hl("@type",                       { fg = p.type })
hl("@type.builtin",               { fg = p.type, italic = true })
hl("@type.definition",            { fg = p.type })
hl("@attribute",                  { fg = p.special })
hl("@property",                   { fg = p.prop })
hl("@function",                   { fg = p.func })
hl("@function.builtin",           { fg = p.func })
hl("@function.call",              { fg = p.func })
hl("@function.macro",             { fg = p.special })
hl("@function.method",            { fg = p.func })
hl("@function.method.call",       { fg = p.func })
hl("@constructor",                { fg = p.type })
hl("@operator",                   { fg = p.operator })
hl("@keyword",                    { fg = p.keyword })
hl("@keyword.coroutine",          { fg = p.keyword })
hl("@keyword.function",           { fg = p.keyword })
hl("@keyword.operator",           { fg = p.keyword })
hl("@keyword.import",             { fg = p.prop })
hl("@keyword.type",               { fg = p.keyword })
hl("@keyword.modifier",           { fg = p.keyword })
hl("@keyword.repeat",             { fg = p.keyword })
hl("@keyword.return",             { fg = p.prop })
hl("@keyword.exception",          { fg = p.prop })
hl("@keyword.conditional",        { fg = p.keyword })
hl("@punctuation.delimiter",      { fg = p.punct })
hl("@punctuation.bracket",        { fg = p.punct })
hl("@punctuation.special",        { fg = p.special })
hl("@comment",                    { link = "Comment" })
hl("@comment.documentation",      { fg = p.comment, italic = true })
hl("@comment.error",              { fg = p.error, bold = true })
hl("@comment.warning",            { fg = p.warn, bold = true })
hl("@comment.todo",               { fg = p.primary, bold = true })
hl("@comment.note",               { fg = p.info, bold = true })
hl("@markup.heading",             { fg = p.fg_ui, bold = true })
hl("@markup.strong",              { bold = true })
hl("@markup.italic",              { italic = true })
hl("@markup.strikethrough",       { strikethrough = true })
hl("@markup.underline",           { underline = true })
hl("@markup.link",                { fg = p.info })
hl("@markup.link.label",          { fg = p.primary })
hl("@markup.link.url",            { fg = p.info, underline = true })
hl("@markup.raw",                 { fg = p.code_inline })
hl("@markup.list",                { fg = p.primary })
hl("@tag",                        { fg = p.prop })
hl("@tag.attribute",              { fg = p.func })
hl("@tag.delimiter",              { fg = p.punct })

-- LSP Semantic Tokens & References
hl("@lsp.type.class",             { link = "@type" })
hl("@lsp.type.decorator",         { link = "@attribute" })
hl("@lsp.type.enum",              { link = "@type" })
hl("@lsp.type.enumMember",        { link = "@constant" })
hl("@lsp.type.function",          { link = "@function" })
hl("@lsp.type.interface",         { link = "@type" })
hl("@lsp.type.macro",             { link = "@function.macro" })
hl("@lsp.type.method",            { link = "@function.method" })
hl("@lsp.type.namespace",         { link = "@module" })
hl("@lsp.type.parameter",         { link = "@variable.parameter" })
hl("@lsp.type.property",          { link = "@property" })
hl("@lsp.type.struct",            { link = "@type" })
hl("@lsp.type.type",              { link = "@type" })
hl("@lsp.type.typeParameter",     { link = "@type" })
hl("@lsp.type.variable",          { fg = "NONE" })
hl("LspReferenceText",            { bg = p.bg_sel })
hl("LspReferenceRead",            { bg = p.bg_sel })
hl("LspReferenceWrite",           { bg = p.bg_sel, underline = true })
hl("LspInlayHint",                { fg = p.fg_dim, bg = p.bg_line, italic = true })
hl("LspSignatureActiveParameter", { fg = p.primary, bold = true })

-- Diagnostics
hl("DiagnosticError",             { fg = p.error })
hl("DiagnosticWarn",              { fg = p.warn })
hl("DiagnosticInfo",              { fg = p.info })
hl("DiagnosticHint",              { fg = p.hint })
hl("DiagnosticOk",                { fg = p.ok })
hl("DiagnosticVirtualTextError",  { fg = p.error, bg = p.err_bg })
hl("DiagnosticVirtualTextWarn",   { fg = p.warn, bg = p.warn_bg })
hl("DiagnosticVirtualTextInfo",   { fg = p.info, bg = p.info_bg })
hl("DiagnosticVirtualTextHint",   { fg = p.hint, bg = p.hint_bg })
hl("DiagnosticUnderlineError",    { sp = p.error, undercurl = true })
hl("DiagnosticUnderlineWarn",     { sp = p.warn, undercurl = true })
hl("DiagnosticUnderlineInfo",     { sp = p.info, undercurl = true })
hl("DiagnosticUnderlineHint",     { sp = p.hint, undercurl = true })

-- Diff & Git
hl("DiffAdd",                     { bg = p.diff_add })
hl("DiffDelete",                  { bg = p.diff_del })
hl("DiffChange",                  { bg = p.diff_change })
hl("DiffText",                    { bg = p.diff_text })
hl("Added",                       { fg = p.ok })
hl("Removed",                     { fg = p.error })
hl("Changed",                     { fg = p.primary })
hl("@diff.plus",                  { link = "Added" })
hl("@diff.minus",                 { link = "Removed" })
hl("@diff.delta",                 { link = "Changed" })

-- Treesitter Context & Rainbow Delimiters
hl("TreesitterContext",           { bg = p.bg_sidebar })
hl("TreesitterContextLineNumber", { fg = p.fg_muted, bg = p.bg_sidebar })
hl("TreesitterContextBottom",     { sp = p.border, underline = true })
hl("RainbowDelimiterBlue",        { fg = p.rainbow[1] })
hl("RainbowDelimiterYellow",      { fg = p.rainbow[2] })
hl("RainbowDelimiterGreen",       { fg = p.rainbow[3] })
hl("RainbowDelimiterViolet",      { fg = p.rainbow[4] })
hl("RainbowDelimiterRed",         { fg = p.rainbow[5] })
hl("RainbowDelimiterCyan",        { fg = p.rainbow[6] })
hl("RainbowDelimiterOrange",      { fg = p.special })

-- blink.cmp
hl("BlinkCmpMenu",                { fg = p.fg, bg = p.bg_float })
hl("BlinkCmpMenuBorder",          { fg = p.border, bg = p.bg_float })
hl("BlinkCmpDoc",                 { fg = p.fg, bg = p.bg_float })
hl("BlinkCmpDocBorder",           { fg = p.border, bg = p.bg_float })
hl("BlinkCmpLabel",               { fg = p.fg })
hl("BlinkCmpLabelDeprecated",     { fg = p.fg_dim, strikethrough = true })
hl("BlinkCmpLabelMatch",          { fg = p.primary, bold = true })
hl("BlinkCmpLabelDetail",         { fg = p.fg_muted })
hl("BlinkCmpLabelDescription",    { fg = p.fg_muted })
hl("BlinkCmpSource",              { fg = p.fg_muted })
hl("BlinkCmpKindFunction",        { fg = p.func })
hl("BlinkCmpKindMethod",          { fg = p.func })
hl("BlinkCmpKindKeyword",         { fg = p.keyword })
hl("BlinkCmpKindVariable",        { fg = p.prop })
hl("BlinkCmpKindClass",           { fg = p.type })
hl("BlinkCmpKindInterface",       { fg = p.type })
hl("BlinkCmpKindStruct",          { fg = p.type })
hl("BlinkCmpKindModule",          { fg = p.type })
hl("BlinkCmpKindProperty",        { fg = p.prop })
hl("BlinkCmpKindField",           { fg = p.prop })
hl("BlinkCmpKindConstant",        { fg = p.const })
hl("BlinkCmpKindSnippet",         { fg = p.string })

-- snacks.nvim
hl("SnacksNormal",                { fg = p.fg, bg = p.bg_float })
hl("SnacksWinBar",                { fg = p.primary, bg = p.bg_float, bold = true })
hl("SnacksBackdrop",              { bg = "#000000" })
hl("SnacksIndent",                { fg = p.indent })
hl("SnacksIndentScope",           { fg = p.primary })
hl("SnacksDashboardHeader",       { fg = p.primary, bold = true })
hl("SnacksDashboardIcon",         { fg = p.primary })
hl("SnacksDashboardKey",          { fg = p.func, bold = true })
hl("SnacksDashboardDesc",         { fg = p.fg_sec })
hl("SnacksDashboardFooter",       { fg = p.fg_muted, italic = true })
hl("SnacksPicker",                { fg = p.fg, bg = p.bg_sidebar })
hl("SnacksPickerBorder",          { fg = p.border, bg = p.bg_sidebar })
hl("SnacksPickerTitle",           { fg = p.primary, bg = p.bg_sidebar, bold = true })
hl("SnacksPickerMatch",           { fg = p.primary, bold = true })
hl("SnacksPickerDir",             { fg = p.fg_muted })
hl("SnacksNotifierInfo",          { fg = p.info })
hl("SnacksNotifierWarn",          { fg = p.warn })
hl("SnacksNotifierError",         { fg = p.error })

-- Ensure Lualine re-evaluates its palette when toggling :Dark / :Light
package.loaded["lualine.themes.antigravity"] = nil
