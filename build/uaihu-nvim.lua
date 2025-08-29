--[[
 * Theme Name:   Uaihu.
 * Description:  A dark theme for neovim.
 * Version:      1.0
 * Author:       Iván Ramos
 * Author Mail:  iardoru@gmail.com
 * Author URI:   
 * License:      MIT
 * License URI:  http://www.opensource.org/licenses/mit-license.php 

 * Requirements
 * ----
 * - https://github.com/hsluv/hsluv-lua
 * - https://github.com/be5invis/Iosevka
 *
]]

local M = {}

---@param color string  -- Base hex color
---@param brightness number? -- Amount of brightness to increase
---@param saturation number? -- Amount of saturation to increase
function M.brighten(color, brightness, saturation)
  brightness = brightness or 0.05
  saturation = saturation or 0.2

  local hsl = hsluv.hex_to_hsluv(color)
  hsl[3] = math.min(hsl[3] + (brightness * 100), 100)
  hsl[2] = math.min(hsl[2] + (saturation * 100), 100)
  return hsluv.hsluv_to_hex(hsl)
end

function M.base()
  -- stylua: ignore
  return {
    Normal   = { fg = "#FCFCFC", bg = "#000000" },
    Comment  = { fg = M.brighten("#FCFCFC", -0.4, 0) },
    String   = { fg = "#FCFCFC" },
    Keyword  = { fg = "#FFC107" },
    Function = { fg = "#FFC107" },
    Special  = { fg = "#FFC107" },

    -- Vim syntax: plain text
    Identifier = { fg = "#FCFCFC" },
    Operator   = { fg = "#FCFCFC" },
    Delimiter  = { fg = "#FCFCFC" },

    -- Vim syntax: symbols
    Statement      = { fg = "#FFC107" },
    Constant       = { fg = "#FFC107" },
    Number         = { fg = "#FFC107" },
    Boolean        = { fg = "#FFC107" },
    Float          = { fg = "#FFC107" },
    Character      = { fg = "#FFC107" },
    Type           = { fg = "#FFC107" },
    StorageClass   = { fg = "#FFC107" },
    Structure      = { fg = "#FFC107" },
    Typedef        = { fg = "#FFC107" },
    PreProc        = { fg = "#FFC107" },
    Include        = { fg = "#FFC107" },
    Define         = { fg = "#FFC107" },
    Macro          = { fg = "#FFC107" },
    PreCondit      = { fg = "#FFC107" },
    Conditional    = { fg = "#FFC107" },
    Repeat         = { fg = "#FFC107" },
    Label          = { fg = "#FFC107" },
    Exception      = { fg = "#FFC107" },
    SpecialChar    = { fg = "#FFC107" },
    Tag            = { fg = "#FFC107" },
    SpecialComment = { fg = "#FFC107" },
    Debug          = { fg = "#FFC107" },

    -- Plain text
    ["@variable"]              = { fg = "#FCFCFC" },
    ["@variable.member"]       = { fg = "#FCFCFC" },
    ["@variable.parameter"]    = { fg = "#FCFCFC" },
    ["@punctuation.bracket"]   = { fg = "#FCFCFC" },
    ["@punctuation.delimiter"] = { fg = "#FCFCFC" },
    ["@operator"]              = { fg = "#FCFCFC" },
    ["@label"]                 = { fg = "#FCFCFC" },
    ["@module"]                = { fg = "#FCFCFC" },

    -- Symbols
    ["@number"]   = { fg = "#FFC107" },
    ["@boolean"]  = { fg = "#FFC107" },
    ["@constant"] = { fg = "#FFC107" },
    ["@type"]     = { fg = "#FFC107" },

    -- Titles
    Title = { fg = "#FFC107" },

    -- dotenv
    envField = { fg = "#FFC107" },

    -- Stylus
    stylusAmpersand     = { fg = "#FFC107" },
    stylusClassChar     = { fg = "#FFC107" },
    stylusComment       = { link = "Comment" },
    stylusControl       = { fg = "#FFC107" },
    stylusFunction      = { fg = "#FFC107" },
    stylusIdChar        = { fg = "#FFC107" },
    stylusImport        = { fg = "#FFC107" },
    stylusInterpolation = { fg = "#FFC107" },

    -- HTML and Twig
    ["@tag.delimiter.html"]  = { fg = "#FFC107" },
    ["@tag.html"]            = { fg = "#FFC107" },
    ["@function.call.twig"]  = { fg = "#FFC107" },
    ["@tag.delimiter.twig"]  = { fg = "#FCFCFC" },
    ["@tag.twig"]            = { fg = "#FFC107" },
  }
end

function M.aerial()
  -- https://github.com/stevearc/aerial.nvim
  -- stylua: ignore
  return {
    AerialNormal = { fg = c.fg, bg = c.none },
    AerialGuide  = { fg = c.fg_gutter },
    AerialLine   = "LspInlayHint",
  }
end

function M.barbar()
  -- stylua: ignore
  return {
    BufferAlternate       = { bg = c.fg_gutter, fg = c.fg },
    BufferAlternateERROR  = { bg = c.fg_gutter, fg = c.error },
    BufferAlternateHINT   = { bg = c.fg_gutter, fg = c.hint },
    BufferAlternateINFO   = { bg = c.fg_gutter, fg = c.info },
    BufferAlternateIndex  = { bg = c.fg_gutter, fg = c.info },
    BufferAlternateMod    = { bg = c.fg_gutter, fg = c.warning },
    BufferAlternateSign   = { bg = c.fg_gutter, fg = c.info },
    BufferAlternateTarget = { bg = c.fg_gutter, fg = c.red },
    BufferAlternateWARN   = { bg = c.fg_gutter, fg = c.warning },
    BufferCurrent         = { bg = c.bg, fg = c.fg },
    BufferCurrentERROR    = { bg = c.bg, fg = c.error },
    BufferCurrentHINT     = { bg = c.bg, fg = c.hint },
    BufferCurrentINFO     = { bg = c.bg, fg = c.info },
    BufferCurrentIndex    = { bg = c.bg, fg = c.info },
    BufferCurrentMod      = { bg = c.bg, fg = c.warning },
    BufferCurrentSign     = { bg = c.bg, fg = c.bg },
    BufferCurrentTarget   = { bg = c.bg, fg = c.red },
    BufferCurrentWARN     = { bg = c.bg, fg = c.warning },
    BufferInactive        = { bg = Util.blend_bg(c.bg_highlight, 0.4), fg = Util.blend_bg(c.dark5, 0.8) },
    BufferInactiveERROR   = { bg = Util.blend_bg(c.bg_highlight, 0.4), fg = Util.blend_bg(c.error, 0.8) },
    BufferInactiveHINT    = { bg = Util.blend_bg(c.bg_highlight, 0.4), fg = Util.blend_bg(c.hint, 0.8) },
    BufferInactiveINFO    = { bg = Util.blend_bg(c.bg_highlight, 0.4), fg = Util.blend_bg(c.info, 0.8) },
    BufferInactiveIndex   = { bg = Util.blend_bg(c.bg_highlight, 0.4), fg = c.dark5 },
    BufferInactiveMod     = { bg = Util.blend_bg(c.bg_highlight, 0.4), fg = Util.blend_bg(c.warning, 0.8) },
    BufferInactiveSign    = { bg = Util.blend_bg(c.bg_highlight, 0.4), fg = c.bg },
    BufferInactiveTarget  = { bg = Util.blend_bg(c.bg_highlight, 0.4), fg = c.red },
    BufferInactiveWARN    = { bg = Util.blend_bg(c.bg_highlight, 0.4), fg = Util.blend_bg(c.warning, 0.8) },
    BufferOffset          = { bg = c.bg_statusline, fg = c.dark5 },
    BufferTabpageFill     = { bg = Util.blend_bg(c.bg_highlight, 0.8), fg = c.dark5 },
    BufferTabpages        = { bg = c.bg_statusline, fg = c.none },
    BufferVisible         = { bg = c.bg_statusline, fg = c.fg },
    BufferVisibleERROR    = { bg = c.bg_statusline, fg = c.error },
    BufferVisibleHINT     = { bg = c.bg_statusline, fg = c.hint },
    BufferVisibleINFO     = { bg = c.bg_statusline, fg = c.info },
    BufferVisibleIndex    = { bg = c.bg_statusline, fg = c.info },
    BufferVisibleMod      = { bg = c.bg_statusline, fg = c.warning },
    BufferVisibleSign     = { bg = c.bg_statusline, fg = c.info },
    BufferVisibleTarget   = { bg = c.bg_statusline, fg = c.red },
    BufferVisibleWARN     = { bg = c.bg_statusline, fg = c.warning },
  }
end

M.groups = {
    M.base(),
    -- M.barbar(),
}

function M.set_options()
    vim.cmd("highlight clear")
    vim.cmd("set termguicolors") -- Enable true colors
    vim.o.background = "dark"

    vim.g.terminal_color_0  = "#000000"
    vim.g.terminal_color_8  = "#000000" -- bright
    vim.g.terminal_color_7  = "#FFFFFF"
    vim.g.terminal_color_15 = "#FFFFFF" -- bright
    vim.g.terminal_color_1  = "#FF6E40"
    vim.g.terminal_color_9  = "#FF6E40" -- bright
    vim.g.terminal_color_2  = "#4CAF50"
    vim.g.terminal_color_10 = "#4CAF50" -- bright
    vim.g.terminal_color_3  = "#F1C40F"
    vim.g.terminal_color_11 = "#F1C40F" -- bright
    vim.g.terminal_color_4  = "#2196F3"
    vim.g.terminal_color_12 = "#2196F3" -- bright
    vim.g.terminal_color_5  = "#FF6E40"
    vim.g.terminal_color_13 = "#FF6E40" -- bright
    vim.g.terminal_color_6  = "#2196F3"
    vim.g.terminal_color_14 = "#2196F3" -- bright

    for _, data in pairs(M.groups) do
        for group, style in pairs(data) do
            -- print(0, group, vim.inspect(style)
            vim.api.nvim_set_hl(0, group, style)
        end
    end
end

return M
        