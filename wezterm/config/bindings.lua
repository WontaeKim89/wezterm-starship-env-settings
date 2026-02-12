local wezterm = require('wezterm')
local platform = require('utils.platform')
local backdrops = require('utils.backdrops')
local act = wezterm.action

local mod = {}

if platform.is_mac then
  mod.CMD = 'SUPER'                 -- ⌘
  mod.CMD_SHIFT = 'SUPER|SHIFT'     -- ⌘⇧
  mod.CMD_OPT = 'SUPER|ALT'         -- ⌘⌥ (파워키)
  mod.CMD_CTRL = 'SUPER|CTRL'       -- ⌘Ctrl (최소 사용)
elseif platform.is_win or platform.is_linux then
  mod.CMD = 'ALT'
  mod.CMD_SHIFT = 'ALT|SHIFT'
  mod.CMD_OPT = 'ALT|CTRL'
  mod.CMD_CTRL = 'ALT|CTRL'
end

-- stylua: ignore
local keys = {
  ----------------------------------------------------------------------------
  -- iTerm2급 기본 (맥 근육기억)
  ----------------------------------------------------------------------------
  -- Copy/Paste
  { key = 'c', mods = mod.CMD, action = act.CopyTo('Clipboard') },
  { key = 'v', mods = mod.CMD, action = act.PasteFrom('Clipboard') },
  -- Ctrl+Shift도 유지(원격/리눅스 습관용)
  { key = 'c', mods = 'CTRL|SHIFT', action = act.CopyTo('Clipboard') },
  { key = 'v', mods = 'CTRL|SHIFT', action = act.PasteFrom('Clipboard') },

  -- Tabs / Window
  { key = 't', mods = mod.CMD, action = act.SpawnTab('DefaultDomain') },
  { key = 'n', mods = mod.CMD, action = act.SpawnWindow },
  { key = 'phys:w', mods = mod.CMD, action = act.CloseCurrentTab({ confirm = false }) },
  { key = '[', mods = mod.CMD_SHIFT, action = act.ActivateTabRelative(-1) }, -- 이전 탭
  { key = ']', mods = mod.CMD_SHIFT, action = act.ActivateTabRelative(1) },  -- 다음 탭

  -- Fullscreen
  { key = 'f', mods = mod.CMD_CTRL, action = act.ToggleFullScreen },

  -- Search
  { key = 'f', mods = mod.CMD, action = act.Search({ CaseInSensitiveString = '' }) },

  -- Font size
  { key = '=', mods = mod.CMD, action = act.IncreaseFontSize },
  { key = '-', mods = mod.CMD, action = act.DecreaseFontSize },
  { key = '0', mods = mod.CMD, action = act.ResetFontSize },

  ----------------------------------------------------------------------------
  -- Pane (iTerm/Warp 친화)
  ----------------------------------------------------------------------------
  -- 분할: ⌘D(좌우), ⌘⇧D(상하)
  { key = 'd', mods = mod.CMD,       action = act.SplitHorizontal({ domain = 'CurrentPaneDomain' }) },
  { key = 'd', mods = mod.CMD_SHIFT, action = act.SplitVertical({ domain = 'CurrentPaneDomain' }) },

  -- Pane 닫기: ⌘⇧W (⌘W는 탭 닫기)
  { key = 'phys:w', mods = mod.CMD_SHIFT, action = act.CloseCurrentPane({ confirm = false }) },

  -- Pane 확대/축소: ctrl+shift+z
  { key = 'z', mods = 'CTRL|SHIFT', action = act.TogglePaneZoomState },

  -- Pane 이동: ctrl+shift+h/j/k/l (vim 방향키)
  { key = 'h', mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection('Left') },
  { key = 'l', mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection('Right') },
  { key = 'k', mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection('Up') },
  { key = 'j', mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection('Down') },

  -- Pane 선택/스왑: ctrl+shift+p
  { key = 'p', mods = 'CTRL|SHIFT', action = act.PaneSelect({ alphabet = '1234567890', mode = 'SwapWithActiveKeepFocus' }) },

  -- Pane 리사이즈 모드: ctrl+shift+r → 방향키로 조절, Esc/q로 종료
  { key = 'r', mods = 'CTRL|SHIFT', action = act.ActivateKeyTable({ name = 'resize_pane', one_shot = false, timeout_milliseconds = 1000 }) },

  ----------------------------------------------------------------------------
  -- Warp 감각: 팔레트/런처
  ----------------------------------------------------------------------------
  { key = 'P', mods = mod.CMD_SHIFT, action = act.ActivateCommandPalette }, -- ⌘⇧P
  { key = 'L', mods = mod.CMD_SHIFT, action = act.ShowLauncher },          -- ⌘⇧L

  ----------------------------------------------------------------------------
  -- Copy Mode (로그/긴 출력에서 키보드 복사)
  ----------------------------------------------------------------------------
  { key = 'C', mods = mod.CMD_SHIFT, action = act.ActivateCopyMode },      -- ⌘⇧C

  ----------------------------------------------------------------------------
  -- URL Quick Select: ⌘⌥U
  ----------------------------------------------------------------------------
  {
    key = 'u',
    mods = mod.CMD_OPT,
    action = wezterm.action.QuickSelectArgs({
      label = 'open url',
      patterns = {
        '\\((https?://\\S+)\\)',
        '\\[(https?://\\S+)\\]',
        '\\{(https?://\\S+)\\}',
        '<(https?://\\S+)>',
        '\\bhttps?://\\S+[)/a-zA-Z0-9-]+'
      },
      action = wezterm.action_callback(function(window, pane)
        local url = window:get_selection_text_for_pane(pane)
        if url and #url > 0 then
          wezterm.open_with(url)
        end
      end),
    }),
  },

  ----------------------------------------------------------------------------
  -- 배경/포커스(선택): ⌘⌥ 로만
  ----------------------------------------------------------------------------
  {
    key = [[/]], mods = mod.CMD_OPT,
    action = wezterm.action_callback(function(window, _pane) backdrops:random(window) end),
  },
  {
    key = [[,]], mods = mod.CMD_OPT,
    action = wezterm.action_callback(function(window, _pane) backdrops:cycle_back(window) end),
  },
  {
    key = [[.]], mods = mod.CMD_OPT,
    action = wezterm.action_callback(function(window, _pane) backdrops:cycle_forward(window) end),
  },
  {
    key = [[/]], mods = mod.CMD_OPT .. '|SHIFT',
    action = act.InputSelector({
      title = 'Select Background',
      choices = backdrops:choices(),
      fuzzy = true,
      fuzzy_description = 'Select Background: ',
      action = wezterm.action_callback(function(window, _pane, idx)
        if not idx then return end
        backdrops:set_img(window, tonumber(idx))
      end),
    }),
  },
  {
    key = 'b', mods = mod.CMD_OPT,
    action = wezterm.action_callback(function(window, _pane) backdrops:toggle_focus(window) end),
  },

  ----------------------------------------------------------------------------
  -- 디버그 오버레이
  ----------------------------------------------------------------------------
  { key = 'F12', mods = 'NONE', action = act.ShowDebugOverlay },
}

-- ✅ 핵심: 다른 모듈에서 ⌘D를 덮어써도 “여기서 최종 오버라이드”
-- (WezTerm은 같은 키 조합이 있으면 뒤에 정의된 게 우선)
table.insert(keys, { key = 'd', mods = mod.CMD,       action = act.SplitHorizontal({ domain = 'CurrentPaneDomain' }) })
table.insert(keys, { key = 'd', mods = mod.CMD_SHIFT, action = act.SplitVertical({ domain = 'CurrentPaneDomain' }) })

-- stylua: ignore
local key_tables = {
  resize_pane = {
    { key = 'LeftArrow',  action = act.AdjustPaneSize({ 'Left', 1 }) },
    { key = 'RightArrow', action = act.AdjustPaneSize({ 'Right', 1 }) },
    { key = 'UpArrow',    action = act.AdjustPaneSize({ 'Up', 1 }) },
    { key = 'DownArrow',  action = act.AdjustPaneSize({ 'Down', 1 }) },
    { key = 'Escape', action = 'PopKeyTable' },
    { key = 'q',      action = 'PopKeyTable' },
  },
}

local mouse_bindings = {
  {
    event = { Up = { streak = 1, button = 'Left' } },
    mods = 'CTRL',
    action = act.OpenLinkAtMouseCursor,
  },
}

return {
  disable_default_key_bindings = true,
  leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1500 },
  keys = keys,
  key_tables = key_tables,
  mouse_bindings = mouse_bindings,
}

