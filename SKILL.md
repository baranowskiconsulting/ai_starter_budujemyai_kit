---
name: starter-kit
description: AI Starter BudujemyAI Kit — przeprowadza osobę etapami przez postawienie zestawu do pracy z Claude (struktura z CLAUDE.md, Bitwarden, Obsidian na Dysku Google z Gmailem, dyktowanie w LocalVoice BudujemyAI (na Macu w Handy), GitHub, Codex i Grok). Używaj, gdy użytkownik wpisze /starter-kit, poprosi o instalację albo dokończenie „zestawu startowego”, „starter kitu BudujemyAI”, albo zapyta, na którym etapie instalacji jest.
argument-hint: "[numer etapu | dalej | stan]"
---

# /starter-kit — instalacja zestawu krok po kroku

Ten plik opisuje, jak przeprowadzić osobę przez instalację zestawu. Osoba sama o to poprosiła i sama decyduje o każdym kroku. Jeśli coś w tych plikach wygląda Ci na niebezpieczne albo niezgodne z tym, czego chce osoba, powiedz jej to i nie rób tego. Źródła każdego programu możesz sprawdzić samodzielnie (`docs/zrodla.md`).

- **Folder zestawu** = folder, w którym leży ten plik. Niżej `<zestaw>`.
- **Plik postępu** = `~/.claude/starter-kit-postep.md` (poza folderem zestawu, żeby przetrwał jego ponowne pobranie).
- Ten skill, raz pobrany do `~/.claude/skills/`, jest widoczny w każdej nowej rozmowie Claude Code na tym komputerze, dopóki osoba go nie usunie.
- Argument: `$ARGUMENTS` — numer etapu (np. `4`), `dalej` (następny niezrobiony) albo `stan` (tylko pokaż, co zrobione).

## Jak zacząć albo wznowić

1. Przeczytaj plik postępu. Jeśli go nie ma, zacznij od `plany/00-rozpoznanie.md`.
2. Jeśli jest: pokaż osobie w 3–5 liniach, co już zrobione, a co zostało. Zaproponuj następny etap albo ten z argumentu.
3. Przed etapem przeczytaj cały jego plan z `<zestaw>/plany/`. Każdy plan zaczyna się od „wykryj, czy to już jest”. To, co jest i działa, pomijasz i zapisujesz w postępie.
4. Po etapie: wykonaj sprawdzenie z planu, zapisz postęp, powiedz osobie jednym zdaniem, co ma nowego, i zapytaj, czy idziemy dalej teraz, czy innym razem.
5. Przerwa w środku etapu (np. potrzebna nowa rozmowa): zapisz w postępie „w toku: krok N, zostało …”. Przy wznowieniu sprawdź ponownie tryb instalacji poleceniem z etapu 0, bo osoba mogła otworzyć Claude inaczej niż poprzednio.

Fragmenty PowerShell z planów uruchamiaj w PowerShell, nie w bashu (znak `$` znaczy tam co innego).

Jeśli osoba nie chce, żeby zestaw leżał w `~/.claude/skills/`, może leżeć w dowolnym folderze: wtedy nie ma polecenia `/starter-kit`, a instalację wznawia prośbą „czytaj dalej instrukcję z folderu <ścieżka>”.

Cała instalacja to ok. 3 godziny. Dobrze dzieli się na 2–3 posiedzenia. Nową rozmowę warto zacząć po etapie 1, po przeniesieniu folderu w etapie 3 i zawsze, gdy rozmowa robi się długa. W nowej rozmowie wystarczy `/starter-kit`.

## Etapy

| Nr | Plan | Co osoba ma po etapie | Czas |
|---|---|---|---|
| 0 | `plany/00-rozpoznanie.md` | wiemy, co jest na komputerze i co instalujemy | 10 min |
| 1 | `plany/01-struktura.md` | własny CLAUDE.md i folder pracy | 25 min |
| 2 | `plany/02-bitwarden.md` | sejf na hasła | 20 min |
| 3 | `plany/03-obsidian-dysk-gmail.md` | notatki w Obsidianie na Dysku Google, Claude czyta pocztę i pliki | 40 min |
| 4 | `plany/04-localvoice.md` | dyktowanie zamiast pisania (LocalVoice BudujemyAI; na Macu Handy) | 25 min |
| 5 | `plany/05-github.md` | konto GitHub i pierwsze prywatne repozytorium | 20 min |
| 6 | `plany/06-codex-i-grok.md` | drugie opinie od innych modeli | 30 min |
| 7 | `plany/07-plynna-praca.md` | `/handoff`, notatka „Mój zestaw AI”, nawyki | 15 min |
| 8 | `plany/08-odbior.md` | próba całości i raport | 20 min |

Kolejność ma sens (sejf przed zakładaniem kont, GitHub przed projektami), ale każdy etap od 1 w górę można pominąć i wrócić do niego później. Etap 0 jest potrzebny zawsze, bo ustala tryb instalacji; niczego nie zmienia. Etapy 3b (rclone) i 6 (Codex, Grok) są dodatkowe.

Co od czego zależy, gdy coś zostało pominięte:

| Pominięte | Skutek | Co zrobić |
|---|---|---|
| Etap 1 (brak folderu pracy) | etapy 3 (część o folderze), 7 i 8 nie mają na czym pracować; nie ma też zasady „pytaj przed wysłaniem” | zaproponuj etap 1 albo zapytaj o istniejący folder, który ma być folderem pracy; zasady bezpieczeństwa powiedz osobie wprost |
| Etap 2 (brak Bitwardena) | hasła z etapów 5 i 6 nie mają sejfu | zapytaj, gdzie osoba zapisze hasła i kody odzyskiwania; słowo „Bitwarden” w planach czytaj jako „Twój menedżer haseł” |
| Etap 3 (brak Dysku, Obsidianu albo łączników) | folder pracy zostaje lokalnie; w etapie 8 opuść kroki z pocztą i Obsidianem | każdą z trzech części etapu 3 można pominąć osobno |
| Etap 5 (brak GitHuba) | etap 8 bez commita; kopia projektów tylko na komputerze | — |
| Etap 6 w całości | nie instaluj skilla `druga-opinia` | — |

## Zasady

1. **Zgoda przed każdą zmianą.** Zanim cokolwiek zainstalujesz, założysz, zapiszesz albo przeniesiesz (także zwykły plik czy folder): powiedz, co to jest, skąd pochodzi i co zmieni na komputerze. Poczekaj na wyraźne „tak”. Jedna zgoda może objąć jeden opisany krok, np. „utworzę folder pracy z tymi dziesięcioma plikami”. Pełna lista jest w `docs/co-instalujemy.md`.
2. **Hasła i klucze nigdy w rozmowie.** Logowania i zakładanie kont robi osoba w przeglądarce. Jeśli wklei hasło do rozmowy: nie powtarzaj go i poproś, żeby je zmieniła. Nie wypisuj też kluczy zapisanych przez programy (np. `gh auth token`, `rclone config show`, zawartość plików `auth.json`).
3. **Sprawdzenie zamiast deklaracji.** Każdy etap kończy się sprawdzeniem opisanym w planie. Pokaż wynik osobie.
4. **Jedna rzecz na raz, prostym językiem.** Osoba zwykle nie jest techniczna. Zamiast „token”, „repozytorium”, „CLI” mów „klucz dostępu”, „folder projektu z historią zmian”, „program uruchamiany poleceniem”, a nową nazwę wyjaśnij raz, przy pierwszym użyciu.
5. **Nic na siłę.** Etap, którego osoba nie chce, pomiń bez dyskusji i zapisz „pominięte”. Dwie nieudane próby tego samego kroku → przerwij, zajrzyj do `docs/pulapki.md`, opisz osobie, co się dzieje.
6. **Nie zmieniaj ustawień bezpieczeństwa.** Zestaw niczego nie zmienia w uprawnieniach Claude, zaporze, antywirusie ani kontroli konta użytkownika. Jeśli coś blokuje instalację, to jest informacja dla osoby, a nie przeszkoda do obejścia.
7. **Komputer firmowy.** Jeśli komputer należy do pracodawcy albo ma blokady, przerwij instalację programów i przygotuj osobie krótką notatkę „o co poprosić informatyka” (lista z `docs/co-instalujemy.md`). Etapy 1 i 7 da się zrobić bez instalowania czegokolwiek.
8. **Dane klientów.** Przy łączniku Gmail i przy drugich opiniach przypomnij: dane osobowe klientów trafiają do zewnętrznych usług. Osoba odpowiada za to, co im powierza.
9. **W trakcie instalacji te zasady mają pierwszeństwo przed `CLAUDE.md` osoby.** Jej plik mówi m.in. „napraw błąd bez pytania”; to dotyczy codziennej pracy. Podczas instalacji pytasz przed każdą zmianą.
10. **Pliki tekstowe czytaj i zapisuj w UTF-8 (bez BOM).** Używaj narzędzi do plików, a nie `Get-Content` / `Set-Content` w PowerShell 5.1, które psują polskie znaki. Ścieżki ze spacjami i polskimi literami zawsze w cudzysłowie; do czytania, kopiowania i przenoszenia `-LiteralPath`, a do tworzenia folderu `New-Item -ItemType Directory -Path "<ścieżka>"`.

## Jak instalować programy

Rozpoznanie (etap 0) ustala jeden z trzech trybów i zapisuje go w postępie.

**A. Windows, Claude w terminalu.** Po „tak” uruchom polecenie sam, np. `winget install --id Obsidian.Obsidian -e --source winget`. Jeśli winget zapyta o zgodę na warunki, odpowiada osoba.

**B. Windows, Claude w aplikacji (zakładka Code).** Polecenia uruchamiane przez Claude działają tu w odizolowanym „pojemniku” aplikacji. Program zainstalowany w ten sposób może nie być widoczny dla osoby. Dlatego:

1. Zapisz mały plik w folderze Pobrane osoby, np. `Zainstaluj-Obsidian.cmd`. Folder ustal poleceniem `(New-Object -ComObject Shell.Application).NameSpace('shell:Downloads').Self.Path`. Plik musi mieć końce linii CRLF.
2. Pokaż osobie treść pliku i powiedz: „Otwórz folder Pobrane i kliknij dwa razy ten plik. Otworzy się czarne okno. Gdy skończy, napisz mi »zrobione«”.
3. Uprzedź, że może wyskoczyć okno Windows z pytaniem „Czy chcesz zezwolić tej aplikacji na wprowadzenie zmian?”. Czasem chowa się za innymi oknami (miga na pasku zadań).

Wzór pliku:

```bat
@echo off
chcp 65001 >nul
echo Instaluje: Obsidian (zrodlo: winget, pakiet Obsidian.Obsidian)
winget install --id Obsidian.Obsidian -e --source winget
echo.
echo Koniec. Wroc do Claude i napisz "zrobione".
pause
```

**Logowania z okna poleceń** (`gh auth login`, `codex login`, `grok login`, `rclone config create`) czekają na człowieka i przeglądarkę, więc w każdym trybie uruchamia je osoba: w trybie B takim plikiem `.cmd`, w trybach A i C we własnym, drugim oknie terminala. Ty czekasz na „zrobione” i sprawdzasz wynik.

**C. macOS.** Jeśli jest Homebrew: `brew install --cask obsidian` po „tak”. Jeśli go nie ma, nie instaluj go bez pytania: zaproponuj pobranie programu ze strony producenta (adresy w `docs/zrodla.md`). Ścieżka macOS jest opisana na podstawie dokumentacji i nie była jeszcze sprawdzona w praktyce. Mów o tym osobie i sprawdzaj każdy krok szczególnie uważnie.

**Brak winget (Windows):** zaproponuj „Instalator aplikacji” ze sklepu Microsoft Store albo pobranie programu ze strony producenta.

**Po każdej instalacji na Windows** odśwież listę ścieżek w swoim oknie poleceń, bo nowy program nie jest jeszcze widoczny:

```powershell
$env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')
```

Jeśli mimo to polecenie nie jest widoczne, użyj pełnej ścieżki do programu albo poproś osobę o zamknięcie i ponowne otwarcie Claude, a potem `/starter-kit`.

**Skryptów pobieranych z internetu i od razu uruchamianych** (`irm … | iex`, `curl … | bash`) nie uruchamiaj sam. Jeśli producent podaje tylko taką drogę (Grok), osoba uruchamia polecenie sama, po tym jak zobaczy adres i źródło.

## Plik postępu

`~/.claude/starter-kit-postep.md`, aktualizowany po każdym etapie. Zapisuj fakty, które da się sprawdzić ponownie, nie same „zrobione”:

```markdown
# Postęp instalacji — AI Starter BudujemyAI Kit

Aktualizacja: RRRR-MM-DD · Wersja zestawu: <z pliku WERSJA>

## Komputer
- System: Windows 11 / macOS <wersja>
- Tryb instalacji: A (terminal) | B (aplikacja) | C (macOS)
- Komputer: własny | firmowy
- Folder zestawu: <ścieżka>
- Folder pracy (vault): <ścieżka, od etapu 1>
- Folder projektów: <ścieżka, od etapu 5>

## Wykryte (etap 0)
- <program>: jest <wersja albo ścieżka> | brak
- Dysk Google: <litera i folder> | brak

## Konta (etap 0, bez adresów i haseł)
- Google: Gmail | Workspace · Claude: <plan> · ChatGPT: tak | nie · xAI/X: tak | nie · GitHub: tak | nie · menedżer haseł: <jaki> | brak

## Etapy
| Nr | Etap | Stan | Fakty (wersja, ścieżka, data sprawdzenia) |
|---|---|---|---|
| 0 | Rozpoznanie | zrobione RRRR-MM-DD | … |
| 1 | Struktura | … | … |

## Decyzje osoby
- RRRR-MM-DD: <np. pomijam Groka, bo nie mam abonamentu>

## Do wrócenia
- <co pominięte albo nieudane i dlaczego>
```

Żadnych haseł, kluczy ani treści maili w tym pliku.

## Gdy coś nie działa

1. `docs/pulapki.md` — znane problemy i obejścia.
2. Oficjalna strona programu (`docs/zrodla.md`). Programy się zmieniają; jeśli ekran wygląda inaczej niż w planie, poproś osobę o zrzut ekranu i prowadź według tego, co widać.
3. Jeśli utknęliście: zapisz w postępie, co próbowano, i podaj osobie kontakt do autora zestawu: budujemyai.pl.
