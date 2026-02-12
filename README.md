# WezTerm + Starship Terminal Environment

macOS 터미널 환경 설정 백업 및 복원용 저장소

![Shell](https://img.shields.io/badge/Shell-Zsh-informational?style=flat&logo=gnu-bash)
![Terminal](https://img.shields.io/badge/Terminal-WezTerm-blueviolet?style=flat)
![Prompt](https://img.shields.io/badge/Prompt-Starship-DD0B78?style=flat&logo=starship)
![Theme](https://img.shields.io/badge/Theme-Tokyo%20Night-1a1b26?style=flat)

## 구성

| 구성 요소 | 설명 |
|-----------|------|
| **WezTerm** | GPU 가속 터미널 에뮬레이터 |
| **Zsh + Oh My Zsh** | 셸 + 플러그인 프레임워크 |
| **Starship** | Tokyo Night 커스텀 프롬프트 |
| **JetBrainsMono Nerd Font** | Nerd Font 아이콘 지원 폰트 |

## 프롬프트 미리보기

```
░▒▓ 󰀵 user  ~/Projects/myapp   main ?1 !2   3.11   18:30
❯
```

세그먼트: `OS+유저` → `디렉토리` → `Git` → `언어 버전` → `Azure/Conda` → `시간`

## 프로젝트 구조

```
├── CLAUDE.md                  # 상세 셋팅 가이드 (설치 → 설정 → 트러블슈팅)
├── starship/
│   └── starship.toml          # Starship 프롬프트 설정 (Tokyo Night)
├── wezterm/
│   ├── wezterm.lua            # WezTerm 진입점
│   └── config/
│       ├── launch.lua         # 기본 셸 (zsh)
│       ├── fonts.lua          # 폰트 (JetBrainsMono Nerd Font, 14pt)
│       ├── appearance.lua     # 외관 (탭바, 커서, 배경)
│       ├── general.lua        # 일반 (IME, 스크롤백, 하이퍼링크)
│       └── bindings.lua       # 키바인딩 (iTerm2/Warp 스타일)
└── zsh/
    └── .zshrc                 # Zsh 설정 (Oh My Zsh + Starship)
```

## 빠른 설치 (macOS)

```bash
# 1. 필수 도구 설치
brew install starship
brew install --cask wezterm font-jetbrains-mono-nerd-font
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# 2. WezTerm 설정 프레임워크 설치
git clone https://github.com/KevinSilvester/wezterm-config.git ~/.config/wezterm

# 3. 이 저장소 clone
git clone https://github.com/WontaeKim89/wezterm-starship-env-settings.git
cd wezterm-starship-env-settings

# 4. 설정 파일 복사
cp starship/starship.toml ~/.config/starship.toml
cp wezterm/config/*.lua ~/.config/wezterm/config/
cp zsh/.zshrc ~/.zshrc

# 5. 적용
source ~/.zshrc
```

> 상세한 설치 과정과 트러블슈팅은 [CLAUDE.md](./CLAUDE.md) 참고

## 주요 키바인딩 (WezTerm)

| 단축키 | 동작 |
|--------|------|
| `⌘T` | 새 탭 |
| `⌘W` | 탭 닫기 |
| `⌘D` / `⌘⇧D` | Pane 좌우 / 상하 분할 |
| `Ctrl+Shift+H/J/K/L` | Pane 이동 (Vim 방향) |
| `Ctrl+Shift+Z` | Pane 확대/축소 |
| `⌘⇧P` | Command Palette |
| `⌘⇧L` | Launcher |

## 참고

- [Starship 공식 문서](https://starship.rs)
- [Starship 프리셋 목록](https://starship.rs/presets/)
- [WezTerm 공식 문서](https://wezfurlong.org/wezterm/)
- [WezTerm 설정 프레임워크 (KevinSilvester)](https://github.com/KevinSilvester/wezterm-config)
