// Opens every file in examples/code in Neovim with the local Uaihu theme,
// takes a screenshot of each one and writes a pass/fail report.
//
// Requirements: X11 session, alacritty, nvim and ImageMagick (import).
// Usage: node test.js [name ...]
//   node test.js                  test every example
//   node test.js javascript       test only one language
//   node test.js python,rust go   several languages, separated by spaces or commas
//   node test.js --help           show this help
//
// Output:
// - report/<YYYY.MM.DD-HH.MM>.md          the report
// - report/<YYYY.MM.DD-HH.MM>.json        the same results with every undefined color and group
// - report/<YYYY.MM.DD-HH.MM>/<name>.jpg  screenshots of the languages that did not pass
// - examples/view/<name>.jpg              screenshots of the languages that passed or were skipped

import { spawn, spawnSync } from "node:child_process"
import { closeSync, copyFileSync, existsSync, mkdirSync, mkdtempSync, openSync, readdirSync, readFileSync, readSync, rmSync, writeFileSync } from "node:fs"
import { tmpdir } from "node:os"
import { dirname, join, relative } from "node:path"
import { performance } from "node:perf_hooks"
import { fileURLToPath } from "node:url"

const DIR_ROOT = dirname(fileURLToPath(import.meta.url))
const DIR_CODE = join(DIR_ROOT, "examples", "code")
const DIR_VIEW = join(DIR_ROOT, "examples", "view")
const DIR_REPORT = join(DIR_ROOT, "report")
const PATH_THEME = join(DIR_ROOT, "build", "uaihu-nvim.lua")
const PATH_PALETTE = join(DIR_ROOT, "global", "uaihu.yaml")

const COLUMNS = 110
const FONT_SIZE = 10
const FONT_SIZE_MIN = 5
const PX_PER_ROW_PER_POINT = 3.7
const SCREEN_MARGIN_PX = 120
const ROWS_CHROME = 3
const ROWS_BOTTOM = 2
const ATTEMPTS_MAX = 4
const TIMEOUT_MS = 60000
const POLL_MS = 20
const DELAY_NVIM_MS = 400
const DELAY_PAINT_MS = 120
const JPG_QUALITY = 85

const NVIM_CMD_NO_LSP = "lua vim.lsp.enable = function() end; vim.lsp.start = function() end"

const LABEL_PASS = "✅ Passed"
const LABEL_FAIL = "❌ Not passed"
const LABEL_NO_HIGHLIGHT = "➖ Skipped (without syntax highlight)"
const LABEL_ERROR = "⚠️ Error"

const LUA_PROBE = `
local path_theme = os.getenv("UAIHU_TEST_THEME")
local path_ready = os.getenv("UAIHU_TEST_READY")
local path_out = os.getenv("UAIHU_TEST_OUT")
local delay = tonumber(os.getenv("UAIHU_TEST_DELAY")) or 400

local function write_json(path, data)
  local file = io.open(path .. ".tmp", "w")
  file:write(vim.json.encode(data))
  file:close()
  os.rename(path .. ".tmp", path)
end

local function hex(value)
  if value == nil then return nil end
  return string.format("#%06X", value)
end

local function group_fg(group)
  if not group or group == "" then return nil end
  local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
  return hex(hl.fg)
end

local function priority_of(item)
  local meta = item.metadata or {}
  return tonumber(meta.priority) or 100
end

local function color_at(buf, row, col, normal)
  local pos = vim.inspect_pos(buf, row, col, { syntax = true, treesitter = true, extmarks = false, semantic_tokens = false })
  local captures = {}
  for index, item in ipairs(pos.treesitter or {}) do
    table.insert(captures, { item = item, index = index })
  end
  table.sort(captures, function(a, b)
    local pa, pb = priority_of(a.item), priority_of(b.item)
    if pa ~= pb then return pa > pb end
    return a.index > b.index
  end)
  for _, entry in ipairs(captures) do
    local group = entry.item.hl_group
    local fg = group_fg(group)
    if fg then return fg, group end
  end
  local syntax = pos.syntax or {}
  for index = #syntax, 1, -1 do
    local group = syntax[index].hl_group
    local fg = group_fg(group)
    if fg then return fg, group end
  end
  return normal, "Normal"
end

local function stage_ready()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local config = vim.api.nvim_win_get_config(win)
    if config.relative ~= "" then pcall(vim.api.nvim_win_close, win, true) end
  end

  local buf = vim.api.nvim_get_current_buf()
  pcall(function()
    local parser = vim.treesitter.get_parser(buf)
    if parser then parser:parse(true) end
  end)
  vim.cmd("redraw!")

  local win = vim.api.nvim_get_current_win()
  local chrome = vim.o.lines - vim.api.nvim_win_get_height(win)
  local text = vim.api.nvim_win_text_height(win, {}).all
  local widest = 0
  for _, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
    widest = math.max(widest, vim.fn.strdisplaywidth(line))
  end
  local content = vim.fn.getwininfo(win)[1].textoff + widest + 1
  write_json(path_ready, {
    content = content,
    windowid = os.getenv("WINDOWID"),
    rows = vim.o.lines,
    columns = vim.o.columns,
    needed = text + chrome,
  })
end

local function stage_analysis()
  local buf = vim.api.nvim_get_current_buf()
  local normal = group_fg("Normal") or "#FFFFFF"
  local comment = group_fg("Comment")
  local colors = {}
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  for row, line in ipairs(lines) do
    for col = 1, #line do
      local char = line:sub(col, col)
      if not char:match("%s") then
        local fg, group = color_at(buf, row - 1, col - 1, normal)
        local entry = colors[fg]
        if not entry then
          entry = { count = 0, groups = {} }
          colors[fg] = entry
        end
        entry.count = entry.count + 1
        entry.groups[group] = (entry.groups[group] or 0) + 1
      end
    end
  end

  local ts_ok, ts_active = pcall(function() return vim.treesitter.highlighter.active[buf] ~= nil end)
  write_json(path_out, {
    normal = normal,
    comment = comment,
    colors = colors,
    treesitter = ts_ok and ts_active,
    syntax = vim.bo[buf].syntax,
    filetype = vim.bo[buf].filetype,
  })
end

package.loaded["uaihu-test-theme"] = nil
local theme = dofile(path_theme)
theme.set_options()

vim.defer_fn(function()
  vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "n", false)
  vim.defer_fn(function()
    local ok, err = pcall(stage_ready)
    if not ok then
      write_json(path_ready, { error = tostring(err) })
      return
    end
    vim.defer_fn(function()
      local ok_analysis, err_analysis = pcall(stage_analysis)
      if not ok_analysis then write_json(path_out, { error = tostring(err_analysis) }) end
    end, 30)
  end, 30)
end, delay)
`

function run(command, args, options = {}) {
  return spawnSync(command, args, { encoding: "utf8", ...options })
}

function sleep(ms) {
  return new Promise((done) => setTimeout(done, ms))
}

function pad(value) {
  return String(value).padStart(2, "0")
}

function stamp_now() {
  const now = new Date()
  const date = `${now.getFullYear()}.${pad(now.getMonth() + 1)}.${pad(now.getDate())}`
  return `${date}-${pad(now.getHours())}.${pad(now.getMinutes())}`
}

function format_duration(ms) {
  const seconds = ms / 1000
  if (seconds < 60) return `${seconds.toFixed(1)}s`
  const minutes = Math.floor(seconds / 60)
  return `${minutes}m ${pad(Math.round(seconds - minutes * 60))}s`
}

function read_palette() {
  const lines = readFileSync(PATH_PALETTE, "utf8").split("\n")
  const colors = new Set()
  let in_color = false
  for (const line of lines) {
    if (/^\S/.test(line)) in_color = line.startsWith("color:")
    if (!in_color) continue
    const match = line.match(/(#[0-9A-Fa-f]{6})"?\s*#(.*)$/)
    if (match && /\b(text|symbols?|keywords?)\b/i.test(match[2])) colors.add(match[1].toUpperCase())
  }
  return colors
}

function list_examples(filters) {
  const names = readdirSync(DIR_CODE).sort((a, b) => a.localeCompare(b))
  const entries = names.map((file) => ({
    file,
    path: join(DIR_CODE, file),
    language: file.split(".")[0].toLowerCase(),
  }))
  if (filters.length === 0) return entries
  return entries.filter((entry) => filters.includes(entry.language) || filters.includes(entry.file))
}

function check_requirements() {
  const missing = []
  for (const command of ["alacritty", "nvim", "import", "xwininfo"]) {
    if (run("which", [command]).status !== 0) missing.push(command)
  }
  if (!process.env.DISPLAY) missing.push("DISPLAY (an X11 session is required)")
  if (!existsSync(PATH_THEME)) missing.push(PATH_THEME)
  if (!existsSync(DIR_CODE)) missing.push(DIR_CODE)
  if (missing.length > 0) {
    console.error(`Missing requirements: ${missing.join(", ")}`)
    process.exit(1)
  }
}

function read_screen_height() {
  const output = run("xwininfo", ["-root"]).stdout ?? ""
  const match = output.match(/Height:\s*(\d+)/)
  return match ? Number(match[1]) : 1080
}

function font_for_rows(rows, screen_height) {
  const size = Math.floor((screen_height - SCREEN_MARGIN_PX) / (PX_PER_ROW_PER_POINT * rows))
  return Math.max(FONT_SIZE_MIN, Math.min(FONT_SIZE, size))
}

function read_png_size(path) {
  const fd = openSync(path, "r")
  const header = Buffer.alloc(24)
  readSync(fd, header, 0, 24, 0)
  closeSync(fd)
  return { width: header.readUInt32BE(16), height: header.readUInt32BE(20) }
}

function trim_screenshot(path_png, path_jpg, ready) {
  const { width, height } = read_png_size(path_png)
  const row = Math.round(height / ready.rows)
  const column = width / ready.columns
  const removed = Math.max(0, ready.rows - ready.needed) * row
  const keep_top = (ready.needed - ROWS_BOTTOM) * row
  const keep_width = Math.min(width, Math.ceil(column * Math.min(ready.columns, Math.max(COLUMNS, ready.content))))

  const args = [path_png]
  if (removed > 0) args.push("-chop", `0x${removed}+0+${keep_top}`)
  if (keep_width < width) args.push("-crop", `${keep_width}x${height - removed}+0+0`, "+repage")
  args.push("-quality", String(JPG_QUALITY), path_jpg)
  return run("magick", args).status === 0
}

async function wait_for_file(path, child) {
  const started = performance.now()
  while (performance.now() - started < TIMEOUT_MS) {
    if (existsSync(path)) return true
    if (child.exitCode !== null) return false
    await sleep(POLL_MS)
  }
  return false
}

async function stop(child) {
  if (child.exitCode !== null || child.signalCode !== null) return
  const closed = new Promise((done) => child.once("exit", done))
  child.kill("SIGKILL")
  await closed
}

async function capture(entry, dir_work, screen_height) {
  const path_ready = join(dir_work, `${entry.language}.ready.json`)
  const path_out = join(dir_work, `${entry.language}.json`)
  const path_shot = join(dir_work, `${entry.language}.jpg`)
  const timings = { ready: 0, shot: 0, analysis: 0, stop: 0 }

  let rows = readFileSync(entry.path, "utf8").split("\n").length + ROWS_CHROME
  let font_size = font_for_rows(rows, screen_height)

  for (let attempt = 1; attempt <= ATTEMPTS_MAX; attempt++) {
    rmSync(path_ready, { force: true })
    rmSync(path_out, { force: true })

    const args = [
      "--title", "uaihu-test",
      "-o", `window.dimensions.columns=${COLUMNS}`,
      "-o", `window.dimensions.lines=${rows}`,
      "-o", `font.size=${font_size}`,
      "-o", "window.opacity=1",
      "-e", "nvim", "--cmd", NVIM_CMD_NO_LSP, entry.path, "-c", `luafile ${join(dir_work, "probe.lua")}`,
    ]
    const started = performance.now()
    const child = spawn("alacritty", args, {
      stdio: "ignore",
      env: {
        ...process.env,
        UAIHU_TEST_THEME: PATH_THEME,
        UAIHU_TEST_READY: path_ready,
        UAIHU_TEST_OUT: path_out,
        UAIHU_TEST_DELAY: String(DELAY_NVIM_MS),
      },
    })

    try {
      const has_ready = await wait_for_file(path_ready, child)
      timings.ready += performance.now() - started
      if (!has_ready) return { error: "nvim did not finish in time", timings }

      const ready = JSON.parse(readFileSync(path_ready, "utf8"))
      if (ready.error) return { error: ready.error, timings }

      if (ready.needed > ready.rows && attempt < ATTEMPTS_MAX) {
        const clamped = ready.rows < rows
        if (clamped) {
          font_size = Math.max(FONT_SIZE_MIN, Math.floor((font_size * ready.rows) / ready.needed))
        } else {
          rows = ready.needed
          font_size = font_for_rows(rows, screen_height)
        }
        continue
      }

      await sleep(DELAY_PAINT_MS)
      const started_shot = performance.now()
      const trim = ready.rows > ready.needed || ready.columns > COLUMNS
      const path_png = join(dir_work, `${entry.language}.png`)
      const shot = trim
        ? run("import", ["-window", ready.windowid, path_png])
        : run("import", ["-window", ready.windowid, "-quality", String(JPG_QUALITY), path_shot])
      const shot_ok = shot.status === 0 && (!trim || trim_screenshot(path_png, path_shot, ready))
      timings.shot += performance.now() - started_shot

      const started_analysis = performance.now()
      const has_out = await wait_for_file(path_out, child)
      timings.analysis += performance.now() - started_analysis
      if (!has_out) return { error: "nvim analysis did not finish in time", timings }

      const data = JSON.parse(readFileSync(path_out, "utf8"))
      if (data.error) return { error: data.error, timings }
      return { data, shot: shot_ok ? path_shot : null, timings }
    } finally {
      const started_stop = performance.now()
      await stop(child)
      timings.stop += performance.now() - started_stop
    }
  }
  return { error: "could not fit the file in the window", timings }
}

function evaluate(data, palette) {
  const normal = data.normal.toUpperCase()
  const allowed = new Set(palette)
  allowed.add(normal)
  if (data.comment) allowed.add(data.comment.toUpperCase())

  const colors = Object.entries(data.colors).map(([color, info]) => ({
    color: color.toUpperCase(),
    count: info.count,
    groups: Object.entries(info.groups).sort((a, b) => b[1] - a[1]).map(([group]) => group),
  }))
  const unexpected = colors.filter((item) => !allowed.has(item.color))
  const comment = data.comment?.toUpperCase()
  const highlighted = colors.filter((item) => item.color !== normal && item.color !== comment)

  if (highlighted.length === 0) {
    const source = data.treesitter ? "treesitter" : data.syntax ? `syntax ${data.syntax}` : "no parser or syntax file"
    const only_comments = colors.some((item) => item.color === comment)
    const detail = only_comments ? "only comments are colored" : "all text uses the base color"
    return { status: LABEL_NO_HIGHLIGHT, notes: `${detail} (${source})`, unexpected, colors }
  }
  if (unexpected.length > 0) {
    unexpected.sort((a, b) => b.count - a.count)
    const notes = unexpected
      .slice(0, 4)
      .map((item) => `${item.color} ← ${item.groups.slice(0, 3).join(", ")}`)
      .join("; ")
    return { status: LABEL_FAIL, notes: `undefined colors: ${notes}`, unexpected, colors }
  }
  return { status: LABEL_PASS, notes: "", unexpected, colors }
}

function store_screenshot(result, language, dir_report) {
  const path_view = join(DIR_VIEW, `${language}.jpg`)
  rmSync(path_view, { force: true })
  if (!result.shot) return null

  if (result.status === LABEL_PASS || result.status === LABEL_NO_HIGHLIGHT) {
    mkdirSync(DIR_VIEW, { recursive: true })
    copyFileSync(result.shot, path_view)
    return path_view
  }
  mkdirSync(dir_report, { recursive: true })
  const path_failed = join(dir_report, `${language}.jpg`)
  copyFileSync(result.shot, path_failed)
  return path_failed
}

function escape_cell(text) {
  return text.replaceAll("|", "\\|")
}

function percent(part, total) {
  return total === 0 ? "0%" : `${((part / total) * 100).toFixed(1)}%`
}

function group_base(group) {
  return group.replace(/\.[a-z0-9_+-]+$/i, "")
}

function summarize_colors(results) {
  const colors = new Map()
  for (const result of results) {
    for (const item of result.unexpected ?? []) {
      const entry = colors.get(item.color) ?? { languages: 0, groups: new Map() }
      entry.languages += 1
      for (const group of item.groups.slice(0, 3)) {
        const base = group_base(group)
        entry.groups.set(base, (entry.groups.get(base) ?? 0) + 1)
      }
      colors.set(item.color, entry)
    }
  }
  return [...colors.entries()]
    .sort((a, b) => b[1].languages - a[1].languages)
    .map(([color, entry]) => ({
      color,
      languages: entry.languages,
      groups: [...entry.groups.entries()].sort((a, b) => b[1] - a[1]).slice(0, 4).map(([group]) => group),
    }))
}

function write_report(path_report, results, meta) {
  const total = results.length
  const count = (label) => results.filter((item) => item.status === label).length
  const passed = count(LABEL_PASS)
  const failed = count(LABEL_FAIL)
  const plain = count(LABEL_NO_HIGHLIGHT)
  const errors = count(LABEL_ERROR)

  const rows = results.map((item) => {
    const link = item.shot_path ? `[view](${relative(dirname(path_report), item.shot_path).replaceAll("\\", "/")})` : "-"
    return `| ${item.language} | ${item.status} | ${link} | ${escape_cell(item.notes)} |`
  })
  const colors = summarize_colors(results).map(
    (item) => `| \`${item.color}\` | ${item.languages} | ${item.groups.map((group) => `\`${group}\``).join(", ")} |`,
  )

  const lines = [
    "# Uaihu theme report",
    "",
    "Checks how the Neovim theme colors the example files in `examples/code`.",
    "A language passes when every colored token uses a text or symbol color from the palette.",
    "",
    "## Summary",
    "",
    "| Result | Languages | Share |",
    "| --- | ---: | ---: |",
    `| ${LABEL_PASS} | ${passed} | ${percent(passed, total)} |`,
    `| ${LABEL_FAIL} | ${failed} | ${percent(failed, total)} |`,
    `| ${LABEL_NO_HIGHLIGHT} | ${plain} | ${percent(plain, total)} |`,
    `| ${LABEL_ERROR} | ${errors} | ${percent(errors, total)} |`,
    `| **Total** | **${total}** | **100%** |`,
    "",
    `Pass rate among tested languages: **${percent(passed, total - plain)}** (${passed} of ${total - plain}). Skipped languages have no syntax highlighter in Neovim, so the theme cannot color them.`,
    "",
    "## Run",
    "",
    "| Item | Value |",
    "| --- | --- |",
    `| Date | ${meta.started.toLocaleString()} |`,
    `| Duration | ${format_duration(meta.duration)} |`,
    `| Neovim | ${meta.versions.nvim} |`,
    `| Alacritty | ${meta.versions.alacritty} |`,
    `| Theme | \`${relative(DIR_ROOT, PATH_THEME)}\` |`,
    `| Palette | \`${relative(DIR_ROOT, PATH_PALETTE)}\` |`,
    "",
  ]
  if (colors.length > 0) {
    lines.push("## Undefined colors", "", "| Color | Languages | Main groups |", "| --- | ---: | --- |", ...colors, "")
  }
  lines.push("## Results", "", "| Language | Result | Screenshot | Notes |", "| --- | --- | --- | --- |", ...rows, "")
  writeFileSync(path_report, lines.join("\n"))
}

function print_timing(results, duration) {
  const timed = results.filter((item) => item.total_ms !== undefined)
  const sum = (key) => timed.reduce((acc, item) => acc + (item.timings?.[key] ?? 0), 0)
  const average = (ms) => format_duration(timed.length ? ms / timed.length : 0)
  const sorted = [...timed].sort((a, b) => a.total_ms - b.total_ms)
  const fastest = sorted[0]
  const slowest = sorted[sorted.length - 1]

  console.log("\nExecution time report")
  console.log("---------------------")
  console.log(`Total          ${format_duration(duration)}`)
  console.log(`Files          ${timed.length}`)
  console.log(`Average        ${average(timed.reduce((acc, item) => acc + item.total_ms, 0))} per file`)
  if (fastest) console.log(`Fastest        ${fastest.language} (${format_duration(fastest.total_ms)})`)
  if (slowest) console.log(`Slowest        ${slowest.language} (${format_duration(slowest.total_ms)})`)
  console.log("Average per phase")
  console.log(`  nvim ready   ${average(sum("ready"))}`)
  console.log(`  screenshot   ${average(sum("shot"))}`)
  console.log(`  analysis     ${average(sum("analysis"))}`)
  console.log(`  close        ${average(sum("stop"))}`)
}

async function main() {
  const started_ms = performance.now()
  check_requirements()

  const args = process.argv.slice(2)
  if (args.includes("--help") || args.includes("-h")) {
    console.log("Usage: node test.js [name ...]\n  names are example languages, separated by spaces or commas, e.g. javascript python,rust")
    return
  }
  const filters = args.flatMap((arg) => arg.split(",")).map((name) => name.trim().toLowerCase()).filter(Boolean)
  const entries = list_examples(filters)
  const unknown = filters.filter((name) => !entries.some((entry) => entry.language === name || entry.file === name))
  if (unknown.length > 0) console.warn(`Unknown examples ignored: ${unknown.join(", ")}`)
  if (entries.length === 0) {
    console.error("No examples matched.")
    process.exit(1)
  }

  const started = new Date()
  const stamp = stamp_now()
  const path_report = join(DIR_REPORT, `${stamp}.md`)
  const dir_report = join(DIR_REPORT, stamp)
  const dir_work = mkdtempSync(join(tmpdir(), "uaihu-test-"))
  mkdirSync(DIR_REPORT, { recursive: true })
  writeFileSync(join(dir_work, "probe.lua"), LUA_PROBE)

  const versions = {
    nvim: (run("nvim", ["--version"]).stdout ?? "").split("\n")[0] || "unknown",
    alacritty: (run("alacritty", ["--version"]).stdout ?? "").trim() || "unknown",
  }
  const palette = read_palette()
  const screen_height = read_screen_height()
  const results = []

  for (const [index, entry] of entries.entries()) {
    const label = `[${index + 1}/${entries.length}] ${entry.language}`
    const started_file = performance.now()
    let result
    try {
      const captured = await capture(entry, dir_work, screen_height)
      if (captured.error) {
        result = { status: LABEL_ERROR, notes: captured.error, timings: captured.timings }
      } else {
        const verdict = evaluate(captured.data, palette)
        result = {
          ...verdict,
          shot: captured.shot,
          timings: captured.timings,
          filetype: captured.data.filetype,
          treesitter: captured.data.treesitter,
          syntax: captured.data.syntax,
        }
      }
    } catch (error) {
      result = { status: LABEL_ERROR, notes: String(error.message ?? error) }
    }
    result.shot_path = store_screenshot(result, entry.language, dir_report)
    result.total_ms = performance.now() - started_file
    results.push({ language: entry.language, ...result })
    console.log(`${label}: ${result.status} (${format_duration(result.total_ms)})`)
  }

  const duration = performance.now() - started_ms
  write_report(path_report, results, { started, duration, versions })
  writeFileSync(join(DIR_REPORT, `${stamp}.json`), JSON.stringify(results.map(({ shot, ...rest }) => rest), null, 2))
  rmSync(dir_work, { recursive: true, force: true })
  console.log(`\nReport: ${path_report}`)
  const count = (label) => results.filter((item) => item.status === label).length
  console.log(`Passed ${count(LABEL_PASS)}, not passed ${count(LABEL_FAIL)}, skipped ${count(LABEL_NO_HIGHLIGHT)}, errors ${count(LABEL_ERROR)}`)
  print_timing(results, duration)
}

main()
