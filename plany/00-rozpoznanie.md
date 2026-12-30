# Etap 0 — Rozpoznanie

**Cel:** dowiedzieć się, co jest na komputerze i jakie konta ma osoba, zanim cokolwiek zmienimy. Ten etap niczego nie instaluje i niczego nie zakłada.

**Ile to trwa:** ok. 10 minut.

## Kroki

### 1. Wyjaśnij, jak będzie wyglądać praca (5 zdań)

Powiedz osobie własnymi słowami:

- Instalacja idzie etapami. Po każdym etapie można przerwać i wrócić innego dnia poleceniem `/starter-kit`.
- Claude będzie co jakiś czas pytał o zgodę na uruchomienie polecenia albo zapis pliku. To normalne i dobre: osoba widzi, co się dzieje. Może kliknąć zgodę jednorazową; nie musi włączać „zawsze pozwalaj”.
- Przed każdą instalacją Claude powie, co instaluje i skąd, i poczeka na „tak”.
- Haseł nie wpisuje się do rozmowy z Claude. Logowania osoba robi sama w przeglądarce.
- Jeśli coś jest niejasne, wystarczy napisać „wyjaśnij prościej”.

### 2. Sprawdź system i tryb pracy (tylko odczyt)

**Windows (PowerShell):**

```powershell
# system
(Get-CimInstance Win32_OperatingSystem).Caption
# czy Claude działa w aplikacji (pojemnik), czy w terminalu
$p = Get-CimInstance Win32_Process -Filter "ProcessId=$PID"; $n = 0; $wAplikacji = $false
while ($p -and $n -lt 10) { if ($p.ExecutablePath -like '*\WindowsApps\Claude_*') { $wAplikacji = $true }; $p = Get-CimInstance Win32_Process -Filter "ProcessId=$($p.ParentProcessId)"; $n++ }
"Claude w aplikacji: $wAplikacji"
# co już jest (pierwsza linia odświeża listę ścieżek tylko w tym oknie poleceń, niczego nie zapisuje)
$env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')
foreach ($t in 'winget','git','gh','node','uv','codex','grok','rclone') { $c = Get-Command $t -ErrorAction SilentlyContinue; if ($c) { "$t => $($c.Source)" } else { "$t => brak" } }
# programy okienkowe
foreach ($id in 'Obsidian.Obsidian','Google.GoogleDrive','cjpais.Handy','Bitwarden.Bitwarden') { $o = winget list --id $id -e 2>$null | Select-String $id; "$id => " + $(if ($o) { 'jest' } else { 'brak' }) }; $global:LASTEXITCODE = 0
# LocalVoice BudujemyAI (dyktowanie, etap 4) nie ma pakietu winget: sprawdzamy jego folder
"LocalVoice => " + $(if (Test-Path -LiteralPath (Join-Path $env:USERPROFILE 'LocalVoice\LocalVoice.cmd')) { 'jest' } else { 'brak' })
# Dysk Google na komputerze (litera i nazwa folderu bywają różne)
Get-CimInstance Win32_LogicalDisk | Where-Object { $_.VolumeName -like '*Google*' } | ForEach-Object { "Dysk Google: $($_.DeviceID)\ => " + ((Get-ChildItem -LiteralPath "$($_.DeviceID)\" -Directory -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Name) -join ', ') }
```

- „Claude w aplikacji: True” → tryb **B**. „False” → tryb **A**. Opis trybów: `SKILL.md`, sekcja „Jak instalować programy”.
- Brak `winget` → zapisz to; przy pierwszej instalacji zaproponuj „Instalator aplikacji” ze sklepu Microsoft Store albo pobieranie ze stron producentów.
- Jeśli `winget` przy pierwszym użyciu zapyta o zgodę na warunki źródła, pokaż pytanie osobie; to ona odpowiada. Bez zgody pomiń sprawdzanie programów okienkowych i zapytaj osobę, które z nich ma.
- Dysk Google: polecenie pokazuje literę dysku i foldery w nim. Folder pracy zakłada się wewnątrz folderu „Mój dysk” albo „My Drive”, np. `G:\Mój dysk`.

**macOS (zsh):**

```bash
sw_vers -productVersion
for t in brew git gh node codex grok rclone; do command -v $t >/dev/null && echo "$t => $(command -v $t)" || echo "$t => brak"; done
ls /Applications | grep -E -i 'obsidian|google drive|handy|bitwarden'
ls ~/Library/CloudStorage 2>/dev/null | grep -i google
```

Tryb **C**.

### 3. Zapytaj o komputer i konta

Zadaj pytania krótko, najlepiej z gotowymi odpowiedziami do kliknięcia:

1. Czy to Twój własny komputer, czy firmowy (od pracodawcy, z blokadami)? → firmowy: zasada 7 ze `SKILL.md`.
2. Czy możesz instalować programy na tym komputerze (znasz hasło administratora albo nie jest potrzebne)?
3. Konto Google: zwykły Gmail czy firmowe Google Workspace (adres we własnej domenie)? Przy Workspace część rzeczy może wymagać zgody administratora.
4. Jaki masz plan Claude (Pro, Max, Team)? Claude Code nie działa na planie bezpłatnym.
5. Czy masz płatny plan ChatGPT? Czy masz abonament X Premium albo SuperGrok? (potrzebne tylko do etapu 6; brak = etap 6 pomijamy albo robimy częściowo)
6. Czy masz konto na GitHubie?
7. Czy używasz już menedżera haseł? Jakiego?

Nie pytaj o hasła ani o adresy e-mail, jeśli nie są potrzebne.

### 4. Pokaż, co zestaw może zainstalować

Pokaż osobie skróconą listę z `docs/co-instalujemy.md` (program, do czego, skąd, czy płatny) i zapytaj, czy któryś etap chce od razu pominąć.

### 5. Zapisz plik postępu

Powiedz osobie, że zapiszesz notatkę z postępem instalacji w pliku `~/.claude/starter-kit-postep.md` (sam tekst, bez haseł), i poczekaj na „tak”. Potem utwórz plik według wzoru ze `SKILL.md`: system, tryb, wyniki z kroku 2 (sekcja „Wykryte”), odpowiedzi z kroku 3 bez danych wrażliwych (sekcja „Konta”), etapy do pominięcia. Pól, których jeszcze nie znasz (folder pracy, folder projektów), nie wypełniaj.

## Sprawdzenie

- Plik postępu istnieje i zawiera tryb instalacji (A, B albo C).
- Osoba potwierdziła listę etapów.

## Gdy coś nie działa

- Polecenia PowerShell zgłaszają błąd uprawnień → nie obchodź tego. Zapytaj osobę o punkt 2 z pytań.
- Dysk Google nie został wykryty, a osoba mówi, że go ma → poproś, żeby otworzyła Eksplorator i powiedziała, pod jaką literą i nazwą widzi swój Dysk. Zapisz to w postępie.

## Jak cofnąć

Usuń plik `~/.claude/starter-kit-postep.md`. Nic innego nie zostało zmienione.
