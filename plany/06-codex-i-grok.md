# Etap 6 — Codex i Grok: drugie opinie

**Cel:** przy ważnej decyzji osoba pisze `/druga-opinia`, a Claude zadaje to samo pytanie jednemu albo dwóm innym modelom (OpenAI i xAI), niezależnie, i porównuje odpowiedzi. Trzy modele rzadko mylą się w tym samym miejscu.

**Ile to trwa:** ok. 30 minut. Każdą z dwóch części można pominąć.

**Co jest potrzebne:**
- Codex: konto ChatGPT. Które plany obejmują Codex, zmienia się; sprawdź z osobą na stronie OpenAI (help.openai.com, „Codex”).
- Grok: konto xAI / X. W chwili premiery narzędzie wymagało abonamentu SuperGrok albo X Premium+; sprawdź aktualne wymagania na docs.grok.com.
- Brak abonamentu → pomiń tę część. Skill `druga-opinia` działa też z jednym modelem.

**Co się zmieni:** do dwóch programów uruchamianych poleceniem, opcjonalna wtyczka do Claude i jeden skill w `~/.claude/skills/`.

| Program | Skąd | Kto utrzymuje |
|---|---|---|
| Codex CLI | Windows: `winget install --id OpenAI.Codex -e --source winget` · macOS: `brew install --cask codex` · albo `npm install -g @openai/codex` · github.com/openai/codex | OpenAI |
| Wtyczka Codex do Claude | github.com/openai/codex-plugin-cc (wymaga Node.js 18.18+) | OpenAI |
| Node.js (tylko dla wtyczki) | Windows: `winget install --id OpenJS.NodeJS.LTS -e --source winget` · macOS: `brew install node` | projekt Node.js |
| Grok CLI | skrypt instalacyjny ze strony docs.grok.com/build/overview | xAI |

## Zanim zaczniesz

Wykryj: `codex --version`, `codex login status`, `grok --version` (albo `~/.grok/bin/grok --version`), `grok -p "OK"`. To, co działa, pomiń.

## Część A — Codex

### 1. Instalacja i logowanie

1. Zainstaluj Codex CLI (po „tak”, tryb ze `SKILL.md`).
2. Logowanie w przeglądarce, kontem ChatGPT (w trybie B uruchamia osoba plikiem `.cmd`):

   ```
   codex login
   ```

3. Sprawdzenie w pustym folderze tymczasowym:

   ```
   codex login status
   codex exec -s read-only --ephemeral --skip-git-repo-check "Odpowiedz jednym slowem: OK"
   ```

### 2. Wtyczka do Claude (opcjonalnie)

Wtyczka dodaje w Claude polecenia `/codex:review` (przegląd zmian w kodzie) i `/codex:rescue` (przekazanie trudnego zadania Codexowi). Przydaje się osobom, które budują projekty z kodem. Do samych drugich opinii nie jest potrzebna.

**Decyzja osoby:** wtyczka to kod od OpenAI wczytywany w każdej rozmowie Claude Code; wymaga też Node.js. Zainstaluj Node.js i wtyczkę tylko po wyraźnym „tak”. Domyślnie: pomiń.

W terminalu:

```
claude plugin marketplace add openai/codex-plugin-cc
claude plugin install codex@openai-codex
```

Albo w oknie rozmowy Claude: `/plugin marketplace add openai/codex-plugin-cc`, potem `/plugin install codex@openai-codex`, `/reload-plugins`, `/codex:setup`. Jeśli w aplikacji te polecenia nie działają, pomiń wtyczkę i zapisz to w postępie.

## Część B — Grok

### 1. Instalacja (uruchamia osoba)

xAI udostępnia Groka jako skrypt pobierany i uruchamiany jednym poleceniem. Takich poleceń Claude nie uruchamia sam.

1. Otwórz z osobą stronę docs.grok.com/build/overview i znajdź aktualne polecenie instalacji dla jej systemu. W dniu sprawdzenia zestawu (patrz `docs/zrodla.md`) były to:
   - Windows (PowerShell): `irm https://x.ai/cli/install.ps1 | iex`
   - macOS: `curl -fsSL https://x.ai/cli/install.sh | bash`
2. Wyjaśnij: polecenie pobiera skrypt z x.ai i instaluje program do folderu `.grok` w katalogu domowym. Adres musi zaczynać się od `https://x.ai/`.
3. Osoba otwiera własne okno PowerShell (Start → wpisz „PowerShell”) albo Terminal i wkleja polecenie ze strony.

### 2. Logowanie i sprawdzenie

```
grok login
grok -p "OK"
```

(`grok login` otwiera przeglądarkę; w trybie B uruchamia osoba.) Jeśli `grok` nie jest widoczny, użyj pełnej ścieżki: Windows (PowerShell) `& "$env:USERPROFILE\.grok\bin\grok.exe"`, macOS `~/.grok/bin/grok`.

Zalogowanie sprawdzaj prawdziwym pytaniem `grok -p "OK"`. Polecenie `grok models` potrafi twierdzić, że nie jesteś zalogowany, choć wszystko działa.

## Część C — skill „druga opinia”

Jeśli części A i B zostały pominięte, pomiń też tę.

1. Sprawdź, czy `~/.claude/skills/druga-opinia/` już istnieje. Jeśli tak, nie nadpisuj: zapytaj osobę, czy zastąpić. Potem skopiuj folder `<zestaw>/szablony/skille/druga-opinia/` do `~/.claude/skills/druga-opinia/` (po „tak”). Skill będzie wczytywany w każdej nowej rozmowie.
2. Skill będzie widoczny w nowej rozmowie jako `/druga-opinia`.
3. Powiedz osobie, kiedy go używać: wycena, ważny mail, umowa, decyzja o zakupie, plan działania. Nie do każdej drobnostki, bo zużywa limity trzech abonamentów.
4. Przypomnij: pytanie trafia do OpenAI i xAI. Bez haseł i bez danych osobowych klientów.

## Sprawdzenie

- Każdy zainstalowany model odpowiedział „OK” na pytanie próbne.
- W nowej rozmowie: `/druga-opinia Czy lepiej wysyłać newsletter we wtorek rano, czy w czwartek po południu?` — osoba dostaje tabelę porównania.

## Gdy coś nie działa

- `codex login` nie otwiera przeglądarki → `codex login --device-auth` (kod wpisywany na stronie; może wymagać włączenia w ustawieniach bezpieczeństwa ChatGPT).
- Grok kończy po jednym zdaniu z `cancelled` → patrz skill `druga-opinia`, krok 4 (dodaj `--disable-web-search`).
- Model przestał odpowiadać po kilku tygodniach → wygasło logowanie: `codex login`, `grok login`.

## Jak cofnąć

- Codex: `codex logout`, potem `winget uninstall --id OpenAI.Codex` (macOS: `brew uninstall --cask codex`); folder ustawień `.codex` w katalogu domowym można usunąć ręcznie.
- Wtyczka: `claude plugin uninstall codex@openai-codex`, `claude plugin marketplace remove openai-codex`. Node.js: `winget uninstall --id OpenJS.NodeJS.LTS` (macOS: `brew uninstall node`).
- Grok: `grok logout`, potem usuń folder `.grok` z katalogu domowego.
- Skill: usuń folder `~/.claude/skills/druga-opinia/`.

## Co zapisać w postępie

Dla każdego: zainstalowane czy pominięte i dlaczego, wersja, data udanej próby. Stan wpisz też do notatki „Mój zestaw AI”.
