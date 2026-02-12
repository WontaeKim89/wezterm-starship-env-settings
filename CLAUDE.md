# 터미널 환경 셋팅 가이드

> 이 문서는 WezTerm + Starship + Zsh 조합의 터미널 환경을 새로운 머신에서 동일하게 재현하기 위한 가이드이다.
> 마지막 업데이트: 2025-02-12

---

## 최종 구성 요약

| 구성 요소 | 역할 | 설정 파일 위치 |
|-----------|------|---------------|
| **WezTerm** | 터미널 에뮬레이터 | `~/.config/wezterm/` |
| **Zsh + Oh My Zsh** | 셸 | `~/.zshrc` |
| **Starship** | 프롬프트 테마 (Tokyo Night) | `~/.config/starship.toml` |
| **JetBrainsMono Nerd Font** | 터미널 폰트 (아이콘 지원 필수) | WezTerm `config/fonts.lua` |

---

## 1단계: 필수 도구 설치 (macOS 기준)

### 1-1. Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 1-2. WezTerm

```bash
brew install --cask wezterm
```

### 1-3. Oh My Zsh

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

### 1-4. Starship

```bash
brew install starship
```

### 1-5. JetBrainsMono Nerd Font

```bash
brew install --cask font-jetbrains-mono-nerd-font
```

---

## 2단계: WezTerm 설정

### 2-1. WezTerm 설정 프레임워크 설치

현재 사용 중인 WezTerm 설정은 커뮤니티 dotfiles 기반이다.
`~/.config/wezterm/` 디렉토리에 이 프로젝트의 `wezterm/` 폴더 내용을 배치한다.

> 전체 WezTerm 설정 프레임워크 원본: https://github.com/KevinSilvester/wezterm-config
> 이 프레임워크를 clone한 뒤 아래 파일들을 덮어쓴다.

```bash
# 프레임워크 clone
git clone https://github.com/KevinSilvester/wezterm-config.git ~/.config/wezterm

# 이 프로젝트의 커스텀 설정으로 덮어쓰기
cp env_setting/wezterm/config/launch.lua   ~/.config/wezterm/config/launch.lua
cp env_setting/wezterm/config/fonts.lua    ~/.config/wezterm/config/fonts.lua
cp env_setting/wezterm/config/appearance.lua ~/.config/wezterm/config/appearance.lua
cp env_setting/wezterm/config/general.lua  ~/.config/wezterm/config/general.lua
cp env_setting/wezterm/config/bindings.lua ~/.config/wezterm/config/bindings.lua
```

### 2-2. 핵심 커스텀 항목

#### `config/launch.lua` — 기본 셸을 zsh로 지정

```lua
-- macOS에서 기본 셸을 zsh로 설정 (fish가 아님!)
elseif platform.is_mac then
   options.default_prog = { 'zsh', '-l' }
```

> **주의**: 원본 프레임워크는 기본 셸이 fish로 되어 있다.
> fish 상태에서는 `source .venv/bin/activate` 같은 bash/zsh 스크립트가 동작하지 않는다.
> 반드시 zsh로 변경해야 한다.

#### `config/fonts.lua` — Nerd Font 설정

```lua
local font_family = 'JetBrainsMono Nerd Font'
local font_size = platform.is_mac and 14 or 9.75
```

> Starship의 아이콘(, , 󰀵 등)이 정상 표시되려면 **Nerd Font** 계열 폰트가 필수이다.

#### `config/bindings.lua` — 주요 단축키

| 단축키 | 동작 |
|--------|------|
| `⌘T` | 새 탭 |
| `⌘W` | 탭 닫기 |
| `⌘D` | 좌우 Pane 분할 |
| `⌘⇧D` | 상하 Pane 분할 |
| `⌘⇧W` | Pane 닫기 |
| `Ctrl+Shift+H/J/K/L` | Pane 이동 (vim 방향) |
| `Ctrl+Shift+Z` | Pane 확대/축소 |
| `⌘⇧P` | Command Palette |
| `⌘⇧L` | Launcher |
| `⌘⌥B` | 배경 이미지 토글 |

---

## 3단계: Zsh 설정

### 3-1. .zshrc 복사

```bash
cp env_setting/zsh/.zshrc ~/.zshrc
```

### 3-2. 핵심 포인트

`.zshrc`에서 반드시 확인해야 할 사항:

```bash
# 1. Oh My Zsh 테마를 비활성화 (Starship과 충돌 방지)
ZSH_THEME=""

# 2. Powerlevel10k 관련 코드가 없어야 함
#    - instant prompt 블록 (if [[ -r ... p10k-instant-prompt ...]]) → 삭제
#    - source ~/.p10k.zsh → 삭제
#    - ZSH_THEME="powerlevel10k/powerlevel10k" → ZSH_THEME=""

# 3. Starship 초기화가 파일 맨 마지막 부근에 있어야 함
eval "$(starship init zsh)"
```

> **충돌 주의**: Powerlevel10k와 Starship이 동시에 로드되면 프롬프트가 깨지거나 P10k 디자인으로 덮어씌워진다.
> Powerlevel10k instant prompt 캐시(`~/.cache/p10k-instant-prompt-*.zsh`)도 삭제해야 한다.
>
> ```bash
> rm -f ~/.cache/p10k-instant-prompt-*.zsh*
> ```

---

## 4단계: Starship 설정

### 4-1. 설정 파일 복사

```bash
mkdir -p ~/.config
cp env_setting/starship/starship.toml ~/.config/starship.toml
```

### 4-2. 현재 테마: Tokyo Night

- **스타일**: 연결형 Powerline 세그먼트 (블루 그라데이션)
- **프리셋 기반**: Starship 공식 Tokyo Night 프리셋 커스텀
- **색상 흐름**: `#a3aed2` → `#769ff0` → `#394260` → `#212736` → `#1a1b26` → `#16161e` (밝은 → 어두운 파랑)

#### 세그먼트 구성

```
░▒▓ [OS+유저] > [디렉토리] > [Git 브랜치/상태] > [언어 버전] > [Azure/Conda] > [시간/Duration]
  (두 번째 줄) ❯ 커서
```

#### 표시되는 모듈

| 세그먼트 | 색상 배경 | 표시 조건 |
|----------|----------|----------|
| OS 아이콘 + 유저명 | `#a3aed2` (밝은 보라) | 항상 |
| 디렉토리 경로 | `#769ff0` (파랑) | 항상 |
| Git 브랜치 / 상태 | `#394260` (진한 남색) | Git 저장소 안에 있을 때 |
| Python / Node / Rust / Go / Java / C / Docker | `#212736` (어두운 남색) | 해당 프로젝트 파일 감지 시 |
| Azure / Conda | `#1a1b26` (거의 검정) | Azure 로그인 / Conda 환경 활성화 시 |
| 명령 실행 시간 / 현재 시각 | `#16161e` (가장 어두움) | 실행 시간 2초 이상 / 항상 |

### 4-3. 다른 테마로 변경하고 싶을 때

Starship 공식 프리셋 적용 명령어:

```bash
# Gruvbox Rainbow (따뜻한 어스톤, 무지개 세그먼트)
starship preset gruvbox-rainbow -o ~/.config/starship.toml

# Pastel Powerline
starship preset pastel-powerline -o ~/.config/starship.toml

# Tokyo Night (공식 기본 — 커스텀 모듈 없음)
starship preset tokyo-night -o ~/.config/starship.toml
```

> 공식 프리셋에는 Azure, cmd_duration 등 커스텀 모듈이 빠져 있다.
> 이 프로젝트의 `starship/starship.toml`이 커스텀 버전이므로 이 파일을 사용하는 것을 권장한다.

---

## 트러블슈팅

### 프롬프트가 기본 zsh로 보일 때

```bash
# Starship이 설치되어 있는지 확인
which starship

# .zshrc 마지막에 아래 줄이 있는지 확인
# eval "$(starship init zsh)"

# 설정 적용
source ~/.zshrc
```

### 아이콘이 깨져서 □ 또는 ? 로 보일 때

Nerd Font가 설치되어 있지 않거나, 터미널 폰트가 Nerd Font로 지정되지 않은 것이다.

```bash
# Nerd Font 설치
brew install --cask font-jetbrains-mono-nerd-font

# WezTerm config/fonts.lua에서 폰트 확인
# local font_family = 'JetBrainsMono Nerd Font'
```

### WezTerm에서 fish가 실행될 때

`~/.config/wezterm/config/launch.lua`에서 기본 셸 확인:

```lua
-- 이 줄이 zsh인지 확인
options.default_prog = { 'zsh', '-l' }

-- fish로 되어 있으면 zsh로 변경
-- options.default_prog = { '/opt/homebrew/bin/fish', '-l' }  -- 이러면 안 됨
```

### Powerlevel10k가 Starship을 덮어쓸 때

```bash
# .zshrc에서 P10k 관련 코드 모두 제거
# 1. 맨 위 instant prompt 블록 삭제
# 2. ZSH_THEME="" 으로 변경
# 3. source ~/.p10k.zsh 줄 삭제

# P10k 캐시 삭제
rm -f ~/.cache/p10k-instant-prompt-*.zsh*

# 새 터미널 열어서 확인
```

---

## 파일 목록

```
env_setting/
├── CLAUDE.md                     # 이 문서
├── starship/
│   └── starship.toml             # Starship 프롬프트 설정 (Tokyo Night 커스텀)
├── wezterm/
│   ├── wezterm.lua               # WezTerm 메인 진입점
│   └── config/
│       ├── launch.lua            # 기본 셸 설정 (zsh)
│       ├── fonts.lua             # 폰트 설정 (JetBrainsMono Nerd Font)
│       ├── appearance.lua        # 외관 설정 (탭바, 커서, 색상 등)
│       ├── general.lua           # 일반 설정 (IME, 스크롤백, 링크 규칙)
│       └── bindings.lua          # 키바인딩 (iTerm2/Warp 스타일)
└── zsh/
    └── .zshrc                    # Zsh 설정 (Oh My Zsh + Starship)
```
