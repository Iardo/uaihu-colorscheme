class Neovim {
    static filepath = './build/uaihu-nvim.lua';

    static template(uaihu) {
        return `\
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
    Normal   = { fg = "${uaihu.color.text_wht}", bg = "${uaihu.color.bg_main}" },
    Comment  = { fg = M.brighten("${uaihu.color.text_wht}", -0.4, 0) },
    String   = { fg = "${uaihu.color.text_wht}" },
    Keyword  = { fg = "${uaihu.color.symbols}" },
    Function = { fg = "${uaihu.color.symbols}" },
    Special  = { fg = "${uaihu.color.symbols}" },

    -- Vim syntax: plain text
    Identifier = { fg = "${uaihu.color.text_wht}" },
    Operator   = { fg = "${uaihu.color.text_wht}" },
    Delimiter  = { fg = "${uaihu.color.text_wht}" },

    -- Vim syntax: symbols
    Statement      = { fg = "${uaihu.color.symbols}" },
    Constant       = { fg = "${uaihu.color.symbols}" },
    Number         = { fg = "${uaihu.color.symbols}" },
    Boolean        = { fg = "${uaihu.color.symbols}" },
    Float          = { fg = "${uaihu.color.symbols}" },
    Character      = { fg = "${uaihu.color.symbols}" },
    Type           = { fg = "${uaihu.color.symbols}" },
    StorageClass   = { fg = "${uaihu.color.symbols}" },
    Structure      = { fg = "${uaihu.color.symbols}" },
    Typedef        = { fg = "${uaihu.color.symbols}" },
    PreProc        = { fg = "${uaihu.color.symbols}" },
    Include        = { fg = "${uaihu.color.symbols}" },
    Define         = { fg = "${uaihu.color.symbols}" },
    Macro          = { fg = "${uaihu.color.symbols}" },
    PreCondit      = { fg = "${uaihu.color.symbols}" },
    Conditional    = { fg = "${uaihu.color.symbols}" },
    Repeat         = { fg = "${uaihu.color.symbols}" },
    Label          = { fg = "${uaihu.color.symbols}" },
    Exception      = { fg = "${uaihu.color.symbols}" },
    SpecialChar    = { fg = "${uaihu.color.symbols}" },
    Tag            = { fg = "${uaihu.color.symbols}" },
    SpecialComment = { fg = "${uaihu.color.symbols}" },
    Debug          = { fg = "${uaihu.color.symbols}" },

    -- Plain text
    ["@variable"]              = { fg = "${uaihu.color.text_wht}" },
    ["@variable.member"]       = { fg = "${uaihu.color.text_wht}" },
    ["@variable.parameter"]    = { fg = "${uaihu.color.text_wht}" },
    ["@punctuation.bracket"]   = { fg = "${uaihu.color.text_wht}" },
    ["@punctuation.delimiter"] = { fg = "${uaihu.color.text_wht}" },
    ["@operator"]              = { fg = "${uaihu.color.text_wht}" },
    ["@label"]                 = { fg = "${uaihu.color.text_wht}" },
    ["@module"]                = { fg = "${uaihu.color.text_wht}" },

    -- Symbols
    ["@number"]   = { fg = "${uaihu.color.symbols}" },
    ["@boolean"]  = { fg = "${uaihu.color.symbols}" },
    ["@constant"] = { fg = "${uaihu.color.symbols}" },
    ["@type"]     = { fg = "${uaihu.color.symbols}" },

    -- Titles
    Title = { fg = "${uaihu.color.symbols}" },

    -- dotenv
    envField = { fg = "${uaihu.color.symbols}" },

    -- Stylus
    stylusAmpersand     = { fg = "${uaihu.color.symbols}" },
    stylusClassChar     = { fg = "${uaihu.color.symbols}" },
    stylusComment       = { link = "Comment" },
    stylusControl       = { fg = "${uaihu.color.symbols}" },
    stylusFunction      = { fg = "${uaihu.color.symbols}" },
    stylusIdChar        = { fg = "${uaihu.color.symbols}" },
    stylusImport        = { fg = "${uaihu.color.symbols}" },
    stylusInterpolation = { fg = "${uaihu.color.symbols}" },

    -- HTML and Twig
    ["@tag.delimiter.html"]  = { fg = "${uaihu.color.symbols}" },
    ["@tag.html"]            = { fg = "${uaihu.color.symbols}" },
    ["@function.call.twig"]  = { fg = "${uaihu.color.symbols}" },
    ["@tag.delimiter.twig"]  = { fg = "${uaihu.color.text_wht}" },
    ["@tag.twig"]            = { fg = "${uaihu.color.symbols}" },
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

    vim.g.terminal_color_0  = "${uaihu.ansi.black}"
    vim.g.terminal_color_8  = "${uaihu.ansi.black}" -- bright
    vim.g.terminal_color_7  = "${uaihu.ansi.white}"
    vim.g.terminal_color_15 = "${uaihu.ansi.white}" -- bright
    vim.g.terminal_color_1  = "${uaihu.ansi.red}"
    vim.g.terminal_color_9  = "${uaihu.ansi.red}" -- bright
    vim.g.terminal_color_2  = "${uaihu.ansi.green}"
    vim.g.terminal_color_10 = "${uaihu.ansi.green}" -- bright
    vim.g.terminal_color_3  = "${uaihu.ansi.yellow}"
    vim.g.terminal_color_11 = "${uaihu.ansi.yellow}" -- bright
    vim.g.terminal_color_4  = "${uaihu.ansi.blue}"
    vim.g.terminal_color_12 = "${uaihu.ansi.blue}" -- bright
    vim.g.terminal_color_5  = "${uaihu.ansi.magenta}"
    vim.g.terminal_color_13 = "${uaihu.ansi.magenta}" -- bright
    vim.g.terminal_color_6  = "${uaihu.ansi.cyan}"
    vim.g.terminal_color_14 = "${uaihu.ansi.cyan}" -- bright

    for _, data in pairs(M.groups) do
        for group, style in pairs(data) do
            -- print(0, group, vim.inspect(style)
            vim.api.nvim_set_hl(0, group, style)
        end
    end
end

return M
        `
    }
}

export default Neovim;
