# Etap 5 — GitHub: konto i pierwsze repozytorium

**Cel:** osoba ma konto na GitHubie połączone z komputerem i umie poprosić Claude: „załóż z tego projekt i zapisz na GitHubie”. Każdy projekt (strona, automatyzacja, skrypt) dostaje historię zmian i kopię poza komputerem.

**Słowniczek dla osoby (powiedz raz):**
- **repozytorium** — folder projektu z pełną historią zmian;
- **commit** — zapisany punkt w historii („stan na teraz”);
- **GitHub** — serwis, na którym leży kopia repozytorium. Prywatne repozytorium widzi tylko właściciel.

**Ile to trwa:** ok. 20 minut.

**Co się zmieni:** konto na github.com (bezpłatne), dwa programy, folder na projekty, jedno prywatne repozytorium próbne.

| Program | Polecenie | Kto utrzymuje |
|---|---|---|
| Git | Windows: `winget install --id Git.Git -e --source winget` · macOS: `brew install git` (albo wbudowany po `xcode-select --install`) | projekt Git |
| GitHub CLI (`gh`) | Windows: `winget install --id GitHub.cli -e --source winget` · macOS: `brew install gh` | GitHub |

## Zanim zaczniesz

Wykryj: `git --version`, `gh --version`, `gh auth status`. Jeśli wszystko jest i `gh` jest zalogowany, przejdź do kroku 3 (tylko podpis zmian), potem do kroku 4.

## Kroki

### 1. Konto (robi osoba w przeglądarce)

1. github.com/signup. Hasło z generatora menedżera haseł (Bitwarden), od razu zapisane w sejfie.
2. Nazwa użytkownika: krótka, bez polskich znaków, może być nazwą marki. Będzie widoczna w adresach.
3. Włącz logowanie dwuetapowe: Settings → Password and authentication → Two-factor authentication. **Kody odzyskiwania zapisz w menedżerze haseł.**
4. Settings → Emails → zaznacz **Keep my email addresses private**. Dzięki temu prywatny adres nie trafia do historii zmian.

### 2. Programy

Zainstaluj Git i GitHub CLI (po „tak”, tryb ze `SKILL.md`). Odśwież ścieżki i sprawdź `git --version`, `gh --version`.

### 3. Połączenie komputera z kontem

Logowanie odbywa się w przeglądarce; Claude nie widzi hasła.

```
gh auth login --web --git-protocol https
```

Polecenie pokaże jednorazowy kod i otworzy stronę GitHuba, gdzie osoba go wpisuje i zatwierdza. Uruchamia je osoba (zasada o logowaniach w `SKILL.md`).

Potem podpis zmian. Najpierw sprawdź, czy już jest: `git config --global user.name` i `git config --global user.email`. Jeśli coś zwracają, zapytaj osobę, czy zostawić. Jeśli puste, powiedz, że zapiszesz jej imię (albo markę) i adres zastępczy GitHuba w ustawieniach gita, i poczekaj na „tak”:

```powershell
gh auth status
gh auth setup-git
$id = gh api user --jq .id
$login = gh api user --jq .login
git config --global user.name "<imię i nazwisko albo marka>"
git config --global user.email "$id+$login@users.noreply.github.com"
```

macOS: `id=$(gh api user --jq .id); login=$(gh api user --jq .login); git config --global user.email "$id+$login@users.noreply.github.com"`.

### 4. Folder na projekty

**Zasada: projekty z kodem leżą poza Dyskiem Google.** Dysk i historia zmian gita wchodzą sobie w drogę (tysiące drobnych plików, konflikty). Notatki → Dysk. Kod → osobny folder + GitHub.

- Windows: `C:\dev`
- macOS: `~/dev`

Zapisz ścieżkę w postępie i w notatce „Mój zestaw AI”.

### 5. Pierwsze repozytorium próbne

**Decyzja osoby:** to utworzy prywatne repozytorium na jej koncie. Zapytaj o zgodę i nazwę (np. `pierwszy-projekt`).

1. Utwórz `<projekty>/pierwszy-projekt/` z plikami:
   - `README.md` — dwa zdania, co to za projekt;
   - `CLAUDE.md` — z `<zestaw>/szablony/projekt/CLAUDE.md`; pola: `{{PROJEKT}}` nazwa, `{{CO}}` „projekt próbny do nauki GitHuba”, `{{DLA_KOGO}}` „dla mnie”, `{{GOTOWE}}` „repozytorium widoczne na github.com”, `{{KTO}}` i `{{VAULT}}` z pliku postępu;
   - `.gitignore` — z liniami `.env` i `STAN.md`.
2. Zapisz i wyślij:

   ```
   git init -b main
   git add .
   git commit -m "Pierwszy commit"
   gh repo create pierwszy-projekt --private --source . --push
   ```

3. Pokaż osobie adres repozytorium i poproś, żeby otworzyła go w przeglądarce.

Powiedz, jak będzie to wyglądać na co dzień: „Zapisz zmiany i wyślij na GitHub” — i Claude robi commit oraz wysyłkę. Zgodnie z `CLAUDE.md` projektu robi to tylko na prośbę.

## Sprawdzenie

- `gh auth status` pokazuje zalogowane konto.
- `gh repo view <nazwa repozytorium> --json visibility --jq .visibility` zwraca `PRIVATE`.
- Osoba widzi repozytorium na github.com i przy nazwie napis „Private”.
- `git log -1 --format=%ae` w projekcie pokazuje adres kończący się na `users.noreply.github.com`.

## Gdy coś nie działa

- `gh` albo `git` „nie jest rozpoznawane” zaraz po instalacji → odśwież ścieżki (`SKILL.md`) albo użyj pełnej ścieżki: `C:\Program Files\GitHub CLI\gh.exe`, `C:\Program Files\Git\cmd\git.exe`.
- Wysyłka odrzucona z komunikatem o prywatnym adresie e-mail → adres w `git config user.email` nie jest adresem noreply; popraw i powtórz commit.
- Strona logowania się nie otwiera → skopiuj adres i kod, które wypisał `gh`, i podaj osobie.

## Jak cofnąć

- Repozytorium próbne: usuwa osoba na github.com (Settings repozytorium → Delete this repository) albo zostawia jako piaskownicę.
- Połączenie: `gh auth logout`; dodatkowo github.com → Settings → Applications → Authorized OAuth Apps → GitHub CLI → Revoke.
- Podpis zmian: `git config --global --unset user.name`, `git config --global --unset user.email`.
- Folder projektów usuwa osoba ręcznie. Programy: Windows `winget uninstall --id GitHub.cli`, `winget uninstall --id Git.Git`; macOS `brew uninstall gh git`.

## Co zapisać w postępie

Nazwa użytkownika GitHub, wersje `git` i `gh`, ścieżka folderu projektów, adres repozytorium próbnego, data próby.
