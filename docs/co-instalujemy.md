# Co zestaw może zainstalować

Pełna lista. Nic z niej nie instaluje się samo: przed każdą pozycją Claude pyta o zgodę, a każdy etap można pominąć. Zestaw nie zmienia ustawień bezpieczeństwa komputera ani uprawnień Claude.

**Kto utrzymuje pakiet** ma znaczenie dla zaufania:
- **producent** — program pobierany prosto od twórcy albo pakiet, który twórca sam publikuje;
- **społeczność** — pakiet w winget albo Homebrew przygotowany przez ochotników na podstawie oficjalnego instalatora;
- **wtyczka społeczności** — dodatek napisany przez osobę trzecią.

Kolumna „Od kogo program” mówi, kto jest twórcą programu. Pakiety winget i Homebrew wskazują na instalator twórcy, ale samych wpisów w tych katalogach nie sprawdzaliśmy pod kątem tego, kto je zgłosił; wyjątkiem jest Handy (macOS), gdzie wiemy, że pakiet prowadzi społeczność. LocalVoice BudujemyAI nie ma pakietu: pobiera się go prosto z repozytorium autora. Kto chce mieć pewność, pobiera program ze strony twórcy (`docs/zrodla.md`).

## Programy

| Etap | Program | Do czego | Płatny? | Pakiet (Windows / macOS) | Od kogo program |
|---|---|---|---|---|---|
| 2 | Bitwarden (rozszerzenie, aplikacja w telefonie; program na komputer opcjonalnie) | sejf na hasła | nie (Premium opcjonalnie) | `Bitwarden.Bitwarden` / `bitwarden` | producent |
| 3 | Google Drive na komputer | folder pracy w chmurze | nie (w ramach konta Google) | `Google.GoogleDrive` / `google-drive` | producent |
| 3 | Obsidian | przeglądanie i pisanie notatek | nie (do użytku osobistego i firmowego) | `Obsidian.Obsidian` / `obsidian` | producent |
| 3b | rclone | odczyt Dokumentów i Arkuszy Google | nie | `Rclone.Rclone` / `rclone` | projekt rclone |
| 4 | LocalVoice BudujemyAI (tylko Windows) | dyktowanie, rozpoznawanie mowy na komputerze | nie | bez pakietu: `git clone` z github.com/baranowskiconsulting/localvoice_budujemyai i skrypt `narzedzia\instaluj.ps1` / — | producent (BudujemyAI) |
| 4 | uv (Windows, dla LocalVoice) | pobiera Pythona 3.13 i części LocalVoice | nie | `astral-sh.uv` / — | producent (Astral) |
| 4 | Handy (tylko macOS) | dyktowanie, rozpoznawanie mowy na komputerze | nie | — / `handy` | społeczność (instalator od autora: handy.computer) |
| 4 (Windows), 5 | Git | pobranie LocalVoice, historia zmian w projektach | nie | `Git.Git` / `git` | projekt Git |
| 5 | GitHub CLI | połączenie z GitHubem | nie | `GitHub.cli` / `gh` | producent |
| 6 | Codex CLI | druga opinia od modelu OpenAI | wymaga konta ChatGPT (sprawdź plan) | `OpenAI.Codex` / `codex` | producent |
| 4 (Windows), 6 | Node.js LTS (okno LocalVoice i wtyczka Codex) | środowisko uruchomieniowe | nie | `OpenJS.NodeJS.LTS` / `node` | projekt Node.js |
| 6 | Grok CLI | druga opinia od modelu xAI | wymaga abonamentu (sprawdź na docs.grok.com) | skrypt z x.ai, uruchamia osoba | producent |

## Dodatki do Claude

| Etap | Co | Skąd | Kto utrzymuje |
|---|---|---|---|
| 3 | Łączniki Gmail, Google Calendar, Google Drive | ustawienia Claude („+” → Łączniki) | Anthropic |
| 6 | Wtyczka Codex (`codex@openai-codex`), opcjonalnie | github.com/openai/codex-plugin-cc | OpenAI |
| 6 | Skill `druga-opinia` | ten zestaw: `szablony/skille/druga-opinia/` | BudujemyAI |
| 7 | Skill `handoff` | ten zestaw: `szablony/skille/handoff/` | BudujemyAI |
| — | Skill `starter-kit` (ten instalator) | ten zestaw | BudujemyAI |

Wtyczka `claude-obsidian` (wtyczka społeczności, wymaga Pythona) nie jest instalowana przez zestaw. Jest opisana w „Co dalej” na stronie.

## Konta, które zakłada albo łączy osoba

| Etap | Konto | Płatne? |
|---|---|---|
| — | Claude (Pro, Max albo Team) | tak, potrzebne przed startem |
| — | Google (Gmail albo Workspace) | nie |
| 2 | Bitwarden, region EU | nie |
| 5 | GitHub | nie |
| 6 | ChatGPT (dla Codexa) | zależnie od planu |
| 6 | xAI / X (dla Groka) | tak |

## Pliki, które zestaw tworzy

- Folder pracy osoby (CLAUDE.md, Start.md, tasks/, foldery obszarów, dwie ściągi).
- `~/.claude/skills/starter-kit/` (ten zestaw), `~/.claude/skills/handoff/`, `~/.claude/skills/druga-opinia/`.
- `~/.claude/starter-kit-postep.md` (postęp instalacji, bez haseł).
- Pliki, które tworzą same programy przy logowaniu: ustawienia gita (`.gitconfig`), `rclone.conf` z kluczem dostępu do Dysku, foldery `.codex` i `.grok` w katalogu domowym. Zestaw ich nie czyta i nie pokazuje.
- Tymczasowo: pliki `Zainstaluj-*.cmd` w folderze Pobrane (Windows, aplikacja Claude); usuwane w etapie 8.
- Folder projektów (`C:\dev` albo `~/dev`) z jednym projektem próbnym.

## Czego zestaw nie robi

- Nie zmienia uprawnień Claude, zapory, antywirusa. Do Claude dodaje tylko wymienione wyżej skille (wczytywane w każdej nowej rozmowie Claude Code) i, za zgodą, wtyczkę Codex.
- Nie zapisuje i nie widzi haseł.
- Nie wysyła maili ani niczego nie publikuje bez wyraźnego „tak” osoby.
- Nie instaluje niczego na serwerach. W telefonie aplikację Bitwarden instaluje osoba sama.
