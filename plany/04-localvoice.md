# Etap 4 — LocalVoice BudujemyAI: dyktowanie zamiast pisania

**Cel:** osoba przytrzymuje klawisz, mówi, puszcza, a tekst pojawia się tam, gdzie stoi kursor: w oknie Claude, w mailu, w komunikatorze. Mówimy 3–4 razy szybciej, niż piszemy, a dłuższe polecenie daje lepszy wynik.

**Ile to trwa:** ok. 25 minut. Większość czasu zajmuje pobieranie: ok. 1,5 GB programu i 1,6 GB modelu mowy.

**Co się zmieni:** jeden nowy program działający w tle i skrót „LocalVoice” na pulpicie. LocalVoice BudujemyAI jest darmowy, ma otwarty kod (Apache 2.0) i rozpoznaje mowę **na komputerze** modelem Whisper, bez wysyłania nagrań do internetu. Zajmuje ok. 3,5 GB miejsca na dysku.

**Tylko Windows 10/11.** Na macOS w tym etapie instalujesz Handy: patrz sekcja „macOS: Handy” na końcu.

| Co | Skąd | Kto utrzymuje |
|---|---|---|
| LocalVoice BudujemyAI | localvoice.budujemyai.pl · github.com/baranowskiconsulting/localvoice_budujemyai (pobierany przez `git clone`) | autor programu (BudujemyAI) |
| Git (pobranie programu i aktualizacje; przyda się też w etapie 5) | `winget install --id Git.Git -e --source winget` | projekt Git |
| uv (sam pobiera Pythona 3.13 dla programu) | `winget install --id astral-sh.uv -e --source winget` | Astral, producent |
| Node.js LTS, wersja 24 lub nowsza (okno programu; przyda się też w etapie 6) | `winget install --id OpenJS.NodeJS.LTS -e --source winget` | projekt Node.js |

LocalVoice nie ma instalatora ani pakietu winget. Program pobiera się z repozytorium autora i składa na komputerze osoby skryptem z tego repozytorium (`narzedzia\instaluj.ps1`). Powiedz to osobie przed zgodą.

## Zanim zaczniesz

Wykryj, co już jest (PowerShell):

```powershell
$env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')
"LocalVoice => " + $(if (Test-Path -LiteralPath (Join-Path $env:USERPROFILE 'LocalVoice\LocalVoice.cmd')) { 'jest' } else { 'brak' })
"Skrot na pulpicie => " + $(if (Test-Path -LiteralPath (Join-Path ([Environment]::GetFolderPath('Desktop')) 'LocalVoice.lnk')) { 'jest' } else { 'brak' })
foreach ($t in 'git','uv','node') { $c = Get-Command $t -ErrorAction SilentlyContinue; if ($c) { "$t => $($c.Source)" } else { "$t => brak" } }
if (Get-Command node -ErrorAction SilentlyContinue) { "node wersja => " + (node --version) }
"Wolne miejsce na C: => {0:N1} GB" -f ((Get-PSDrive C).Free / 1GB)
```

- **LocalVoice jest i działa** → pomiń instalację, przejdź do kroku 2 (ustawienia).
- **Skrót na pulpicie jest, a folderu `%USERPROFILE%\LocalVoice` nie ma** → LocalVoice stoi w innym folderze. Zapytaj osobę, czy działa, i nie instaluj go drugi raz.
- **Na komputerze jest Handy** (etap 0) i osoba z niego korzysta → zapytaj, czy zostaje przy Handy, czy przechodzi na LocalVoice. Oba robią to samo; LocalVoice ma do wyboru modele Whisper i działa z jednym klawiszem. Jeśli zostaje przy Handy, sprawdź tylko jego ustawienia z sekcji „macOS: Handy” (na Windows bez zgód Mikrofon i Dostępność) i przejdź do kroku 3.
- **Node.js starszy niż 24** → zaproponuj aktualizację po „tak”: `winget upgrade --id OpenJS.NodeJS.LTS -e --source winget`.
- **Mniej niż 4 GB wolnego miejsca** → powiedz to osobie; w kroku 2 wybierze mniejszy model small (0,5 GB).

Zapytaj, czy osoba ma mikrofon: wbudowany w laptopa wystarczy, słuchawki z mikrofonem dają lepszy wynik.

## Kroki

### 1. Instalacja

Po „tak”, zgodnie z trybem ze `SKILL.md`. Program trafia do folderu `LocalVoice` w folderze osoby (`%USERPROFILE%\LocalVoice`).

**Tryb B (Claude w aplikacji):** zapisz w Pobranych plik `Zainstaluj-LocalVoice.cmd` (końce linii CRLF) i pokaż go osobie przed uruchomieniem:

```bat
@echo off
chcp 65001 >nul
echo Instaluje: LocalVoice BudujemyAI (zrodlo: github.com/baranowskiconsulting/localvoice_budujemyai)
echo Brakujace narzedzia z winget: Git, uv, Node.js LTS (tylko te, ktorych nie ma na komputerze).
echo Pobieranie trwa kilka minut. Nie zamykaj tego okna.
echo.
where git >nul 2>nul || winget install --id Git.Git -e --source winget
where uv >nul 2>nul || winget install --id astral-sh.uv -e --source winget
where node >nul 2>nul || winget install --id OpenJS.NodeJS.LTS -e --source winget
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference = 'Stop'; $env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User'); $f = Join-Path $env:USERPROFILE 'LocalVoice'; if (-not (Test-Path -LiteralPath $f)) { git clone https://github.com/baranowskiconsulting/localvoice_budujemyai $f; if ($LASTEXITCODE) { throw 'Pobranie programu nie wyszlo' } }; & (Join-Path $f 'narzedzia\instaluj.ps1'); & (Join-Path $f 'narzedzia\skrot-na-pulpicie.ps1')"
echo.
if errorlevel 1 (echo Instalacja przerwana bledem. Zaznacz tekst powyzej, skopiuj go i wklej Claude.) else (echo Koniec. Na pulpicie jest skrot LocalVoice. Wroc do Claude i napisz "zrobione".)
pause
```

Powiedz osobie wprost, co robi plik: doinstalowuje tylko brakujące narzędzia z winget, pobiera LocalVoice z GitHuba, instaluje jego części (Python, Electron) i kładzie skrót na pulpicie. Flaga `-ExecutionPolicy Bypass` dotyczy tylko tego jednego uruchomienia skryptów LocalVoice i nie zmienia ustawień komputera. Jeśli komputer firmowy blokuje skrypty, to informacja dla osoby (zasada 6), nie przeszkoda do obejścia.

**Tryb A (Claude w terminalu):** po „tak” uruchom te same kroki sam, w PowerShell: brakujące pakiety z tabeli, odświeżenie ścieżek (`SKILL.md`), potem:

```powershell
$f = Join-Path $env:USERPROFILE 'LocalVoice'
git clone https://github.com/baranowskiconsulting/localvoice_budujemyai "$f"
powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $f 'narzedzia\instaluj.ps1')
powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $f 'narzedzia\skrot-na-pulpicie.ps1')
```

Sprawdzenie po instalacji: jest plik `%USERPROFILE%\LocalVoice\node_modules\electron\dist\electron.exe` i skrót `LocalVoice.lnk` na pulpicie.

### 2. Pierwsze uruchomienie i ustawienia (klika osoba w panelu; Claude mówi, gdzie)

Osoba otwiera skrót **LocalVoice** z pulpitu. Panel ma jedną kolumnę, dół widać po przewinięciu.

1. **Model Whisper:** przy **large-v3-turbo** kliknij **Pobierz** (1,6 GB, pasek postępu). To model trybu „Auto”. Na słabszym laptopie bez karty NVIDIA albo przy małej ilości miejsca: **small** (0,5 GB, mniej dokładny). Największy large-v3 (3 GB) nie jest potrzebny na start.
2. **Skrót klawiszowy:** domyślnie **Prawy Ctrl**. Przytrzymaj = słucha, puść = przepisuje i wkleja, **Esc** w trakcie anuluje. Jeśli Prawy Ctrl jest zajęty, „Zmień” i naciśnij inny klawisz albo kombinację.
3. **Mikrofon:** ten, którego osoba naprawdę używa. „Domyślny mikrofon Windows” też działa.
4. **Język:** **Polski**. „Wykryj sam” tylko wtedy, gdy osoba dyktuje w kilku językach.
5. **Uruchamiaj z Windowsem:** włączone. Program startuje schowany w zasobniku przy zegarze.

Zapis każdej transkrypcji do pliku `.txt` jest opcjonalny i domyślnie wyłączony. Ustawienia zmienia osoba w panelu, nie przez edycję plików programu.

Zamknięcie okna chowa panel do zasobnika i skrót działa dalej. Program kończy się dopiero przez „Zakończ” w menu ikony przy zegarze.

### 3. Pierwsza próba

1. Osoba klika w pole wiadomości w Claude.
2. Przytrzymuje Prawy Ctrl i mówi: „Napisz jedno zdanie o tym, czym się zajmuję.” Puszcza.
3. Na dole ekranu widać plakietkę „Słucham”, potem „Przepisuję…”, a tekst pojawia się w polu. Enter.

Pierwsze przepisanie po uruchomieniu trwa dłużej, bo model się wczytuje.

### 4. Jak dyktować polecenie

Przekaż osobie schemat czterech części. Niech powie go własnymi słowami na jednym ze swoich zadań:

1. **Kontekst** — „Piszę do klienta, który od miesiąca nie odpowiada na ofertę…”
2. **Zadanie** — „…napisz krótkiego maila z przypomnieniem…”
3. **Format** — „…najwyżej pięć zdań, na ty, bez nacisku…”
4. **Po czym poznam, że dobre** — „…ma kończyć się jednym konkretnym pytaniem.”

Dwie rady: mów pełnymi zdaniami, tak jak do człowieka, i nie poprawiaj literówek po dyktowaniu, Claude zrozumie. LocalVoice nie ma listy własnych słów: jeśli program myli nazwę firmy albo nazwisko, popraw je przy czytaniu albo napisz Claude, jak brzmi poprawnie.

## Sprawdzenie

- Osoba podyktowała do Claude polecenie złożone z czterech części i dostała odpowiedź.
- LocalVoice jest w zasobniku przy zegarze i wystartuje sam po ponownym uruchomieniu komputera (przełącznik włączony).

## Gdy coś nie działa

- Czarne okno instalacji kończy się błędem → osoba zaznacza tekst, kopiuje i wkleja Claude. Najczęściej: brak internetu, brak miejsca albo blokada skryptów na komputerze firmowym.
- Po przytrzymaniu klawisza nic się nie dzieje → sprawdź ikonę przy zegarze; jeśli jej nie ma, uruchom skrót LocalVoice z pulpitu.
- Nic się nie wkleja → LocalVoice nie wkleja do programów uruchomionych „jako administrator”. Spróbuj w zwykłym oknie Claude.
- Nagrywa ciszę → w panelu wybrany zły mikrofon albo Windows nie pozwala aplikacjom na mikrofon: Ustawienia → Prywatność i zabezpieczenia → Mikrofon → włącz dostęp dla aplikacji klasycznych.
- Tekst pojawia się po kilku sekundach → bez karty NVIDIA model pracuje na procesorze. Pobierz i wybierz **small**.
- Skrót robi coś innego (np. zmienia język klawiatury) → w panelu „Zmień” i wybierz inny klawisz.

## Aktualizacja

Gdy autor wyda poprawki: „Zakończ” w menu ikony przy zegarze, potem w folderze programu `git pull` i ponownie `narzedzia\instaluj.ps1` (w trybie B tym samym sposobem, plikiem `.cmd` uruchamianym przez osobę).

## Jak cofnąć

W panelu wyłącz „Uruchamiaj z Windowsem”, potem „Zakończ” w menu ikony przy zegarze. Usuń folder `%USERPROFILE%\LocalVoice` i skrót z pulpitu. Modele leżą w `%USERPROFILE%\.cache\huggingface\hub` (foldery `models--Systran--faster-whisper-…` i `models--mobiuslabsgmbh--faster-whisper-large-v3-turbo`); usuń je, jeśli nie używa ich inny program. Git, uv i Node.js zostają, bo przydają się w etapach 5 i 6; można je odinstalować w ustawieniach Windows.

## macOS: Handy

LocalVoice nie działa na macOS. Na Macu w tym etapie instalujesz **Handy**: darmowy, z otwartym kodem, też rozpoznaje mowę na komputerze.

| Skąd | Polecenie | Kto utrzymuje |
|---|---|---|
| Strona producenta | handy.computer albo github.com/cjpais/Handy/releases | autor Handy |
| Homebrew | `brew install --cask handy` | społeczność (nie autor) |

Powiedz osobie o tej różnicy i daj wybór. Wykryj, czy Handy już jest (rozpoznanie). Przy pierwszym uruchomieniu: Ustawienia systemowe → Prywatność i ochrona → **Mikrofon** oraz **Dostępność** → włącz Handy. Bez „Dostępności” Handy nie wklei tekstu.

Ustawienia w oknie Handy (nazwy opcji mogą się różnić między wersjami; jeśli ekran wygląda inaczej, poproś o zrzut):

1. **Model** do polskiego: **Parakeet V3** albo **Whisper**. Model z „EN” w nazwie jest tylko do angielskiego.
2. **Język:** polski albo automatyczne wykrywanie.
3. **Mikrofon:** ten, którego osoba naprawdę używa.
4. **Skrót:** domyślnie Option+Spacja, tryb **przytrzymaj i mów**.
5. **Uruchamiaj przy starcie systemu** i **startuj zminimalizowany:** włączone.

Dalej kroki 3 i 4 tak jak wyżej. Gdy nic się nie wkleja: brak zgody „Dostępność”. Cofnięcie: przeciągnij Handy z Programów do kosza albo `brew uninstall --cask handy`.

## Co zapisać w postępie

Program (LocalVoice albo Handy) i jego wersja (`git -C "$env:USERPROFILE\LocalVoice" log -1 --format=%cd --date=short` dla LocalVoice), wybrany model, skrót, data udanej próby. Skrót wpisz też do notatki „Mój zestaw AI”.
