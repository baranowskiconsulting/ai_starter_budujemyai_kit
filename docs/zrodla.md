# Źródła i polecenia

Sprawdzone **2026-12-03** (LocalVoice BudujemyAI i uv: **2026-12-31**) w dokumentacji producentów, w repozytoriach na GitHubie, poleceniem `winget show` oraz w katalogu Homebrew. Programy się zmieniają: jeśli coś nie zgadza się z tym, co widzisz, wierz stronie producenta. Ponowne sprawdzenie pakietów i adresów: `narzedzia/sprawdz-zrodla.ps1`.

| Program | Strona producenta | Windows | macOS | Logowanie / pierwszy start |
|---|---|---|---|---|
| Claude Code | code.claude.com/docs | `winget install --id Anthropic.ClaudeCode -e` · aplikacja: `Anthropic.Claude` | `brew install --cask claude-code` | uruchom i zaloguj w przeglądarce; wymaga planu Pro, Max, Team albo Enterprise |
| Bitwarden | bitwarden.com | `winget install --id Bitwarden.Bitwarden -e` | `brew install --cask bitwarden` | region EU wybierany na ekranie logowania; sejf w przeglądarce: vault.bitwarden.eu |
| Google Drive na komputer | google.com/drive/download | `winget install --id Google.GoogleDrive -e` | `brew install --cask google-drive` | logowanie kontem Google w oknie programu |
| Obsidian | obsidian.md | `winget install --id Obsidian.Obsidian -e` | `brew install --cask obsidian` | „Otwórz folder jako sejf” |
| rclone | rclone.org/drive | `winget install --id Rclone.Rclone -e` | `brew install rclone` | `rclone config create gdrive drive scope=drive.readonly` (zgoda Google w przeglądarce) |
| LocalVoice BudujemyAI | localvoice.budujemyai.pl · github.com/baranowskiconsulting/localvoice_budujemyai | `git clone https://github.com/baranowskiconsulting/localvoice_budujemyai`, potem `narzedzia\instaluj.ps1` i `narzedzia\skrot-na-pulpicie.ps1` (wymaga Git, uv, Node.js 24+) | — (tylko Windows) | skrót „LocalVoice” na pulpicie; w panelu Pobierz model large-v3-turbo; skrót domyślny Prawy Ctrl |
| uv | docs.astral.sh/uv | `winget install --id astral-sh.uv -e` | — | — |
| Handy (macOS) | handy.computer · github.com/cjpais/Handy | — | `brew install --cask handy` | zgody Mikrofon i Dostępność; skrót domyślny Option+Spacja |
| Git | git-scm.com | `winget install --id Git.Git -e` | `brew install git` | `git config --global user.name`, `user.email` |
| GitHub CLI | cli.github.com | `winget install --id GitHub.cli -e` | `brew install gh` | `gh auth login --web --git-protocol https` |
| Codex CLI | github.com/openai/codex | `winget install --id OpenAI.Codex -e` albo `npm install -g @openai/codex` | `brew install --cask codex` | `codex login`; stan: `codex login status` |
| Wtyczka Codex | github.com/openai/codex-plugin-cc | `claude plugin marketplace add openai/codex-plugin-cc`, `claude plugin install codex@openai-codex` | to samo | `/codex:setup`; wymaga Node.js 18.18+ |
| Node.js LTS | nodejs.org | `winget install --id OpenJS.NodeJS.LTS -e` | `brew install node` | — |
| Grok CLI | docs.grok.com/build/overview · github.com/xai-org/grok-build | `irm https://x.ai/cli/install.ps1 \| iex` | `curl -fsSL https://x.ai/cli/install.sh \| bash` | `grok login`; próba: `grok -p "OK"` |
| Łączniki Claude | support.claude.com (artykuł o łącznikach) · claude.ai/customize/connectors | w Claude: „+” → Łączniki | to samo | zgoda Google w przeglądarce |

Do poleceń `winget install` zestaw dodaje `--source winget`, żeby pakiet pochodził z katalogu winget, a nie ze sklepu.

## Czego nie udało się potwierdzić w źródłach (stan na 2026-12-03)

- **Grok:** dokumentacja podaje też drugi zestaw adresów skryptu (`https://x.ai/cli/unified/install.ps1` i `install.sh`); oba odpowiadały. Wymagany abonament: wpis o premierze mówił o SuperGrok i X Premium+, aktualna dokumentacja mówi tylko o „koncie albo kluczu”. Sprawdź na stronie przed instalacją.
- **Codex:** źródła OpenAI różnią się co do tego, które plany ChatGPT obejmują Codex. Sprawdź na help.openai.com.
- **Handy (macOS):** pakiet Homebrew nie jest utrzymywany przez autora programu. Nazwy modeli w oknie programu mogą się zmieniać; do polskiego nadają się Whisper i Parakeet V3.
- **LocalVoice BudujemyAI:** instalacja z repozytorium sprawdzona na Windows 11 z Node.js 24 i gotowymi Git oraz uv (patrz niżej). Z Node.js 26 (obecne LTS w winget) i na czystym komputerze, gdzie plik `.cmd` instaluje też Git, uv i Node.js, jeszcze nie: to część pilotażu na czystym Windows.
- **Dysk Google:** litera dysku i nazwa folderu („Mój dysk” / „My Drive”) zależą od komputera i języka; zestaw je wykrywa. Tryb strumieniowy czy lustrzany: Google niczego nie zaleca; zestaw zaleca „Dostępne offline” dla folderu pracy.
- **rclone `config create` dla Dysku Google:** opisane według dokumentacji, nieuruchomione podczas przygotowania zestawu (wymaga logowania osoby). Odczyt Dokumentów Google przez `lsjson` i `backend copyid` sprawdzony w praktyce.
- **Ścieżka macOS:** cała opisana według dokumentacji, niesprawdzona na komputerze.

## Co sprawdzono w praktyce na Windows 11 (2026-12-03)

- Wszystkie identyfikatory winget z tabeli istnieją (`winget show`).
- Wykrywanie Claude w aplikacji (kontener) i Dysku Google: polecenia z `plany/00-rozpoznanie.md`.
- Flagi `codex exec -s read-only --ephemeral --skip-git-repo-check` (Codex 0.172) i `grok --prompt-file … --permission-mode dontAsk --no-subagents --max-turns` (Grok 1.0.92).
- `rclone lsjson`, `rclone cat`, `rclone backend copyid` z `--drive-export-formats txt` (rclone 1.75).
