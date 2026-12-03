# Etap 3 — Obsidian, Dysk Google i Gmail

**Cel:**
- folder pracy leży na Dysku Google osoby (kopia w chmurze, dostęp z drugiego komputera),
- osoba przegląda i pisze notatki w Obsidianie,
- Claude może czytać pocztę, kalendarz i pliki przez oficjalne łączniki,
- dodatkowo (3b): Claude czyta treść Dokumentów i Arkuszy Google przez rclone.

**Ile to trwa:** 3a ok. 30 minut, 3b ok. 10 minut.

**Co się zmieni:** dwa nowe programy (Google Drive na komputer, Obsidian), folder pracy przeniesiony na Dysk, trzy łączniki włączone na koncie Claude; w 3b program rclone i jego połączenie z Dyskiem.

| Program | Skąd | Kto utrzymuje pakiet |
|---|---|---|
| Google Drive na komputer | Windows: `winget install --id Google.GoogleDrive -e --source winget` · macOS: `brew install --cask google-drive` · albo google.com/drive/download | Google |
| Obsidian | Windows: `winget install --id Obsidian.Obsidian -e --source winget` · macOS: `brew install --cask obsidian` · albo obsidian.md | Obsidian |
| rclone (3b) | Windows: `winget install --id Rclone.Rclone -e --source winget` · macOS: `brew install rclone` · albo rclone.org | rclone (otwarte oprogramowanie) |

Tryby instalacji (A, B, C): `SKILL.md`, sekcja „Jak instalować programy”.

## Zanim zaczniesz

Wykryj, co już jest: Dysk Google na komputerze (rozpoznanie), Obsidian, czy folder pracy już leży na Dysku, czy łączniki są włączone (sprawdź listę narzędzi dostępnych w tej rozmowie albo `/mcp`).

Etap ma trzy części, które można pominąć osobno: **Dysk** (kroki 1–3), **Obsidian** (krok 4), **łączniki** (krok 5). Jeśli nie ma folderu pracy (etap 1 pominięty), kroki 2–4 nie mają czego przenosić ani otwierać: zaproponuj etap 1 albo zapytaj o istniejący folder notatek.

## 3a. Kroki

### 1. Google Drive na komputer

1. Zainstaluj (po „tak”). Osoba loguje się w oknie, które się otworzy, na konto Google, którego używa do pracy.
2. Znajdź folder Dysku. **Nie zakładaj z góry litery ani nazwy.**
   - Windows: polecenie z etapu 0 (dysk o nazwie „Google Drive”; folder to np. `G:\Mój dysk` albo `G:\My Drive`).
   - macOS: `ls ~/Library/CloudStorage/` (folder zaczynający się od `GoogleDrive-`), w nim `Mój dysk` albo `My Drive`.
3. Zapisz pełną ścieżkę w postępie.

### 2. Przenieś folder pracy na Dysk (jeśli jeszcze tam nie leży)

1. **Ta rozmowa nie może być otwarta w folderze, który przenosisz.** Jeśli jest: zapisz postęp („w toku: etap 3, krok 2”), poproś osobę o nową rozmowę otwartą w katalogu domowym i `/starter-kit 3`.
2. Poproś osobę o zamknięcie Obsidianu i innych rozmów Claude otwartych w starym folderze.
3. Policz pliki w starym folderze (PowerShell: `(Get-ChildItem -LiteralPath "<stary folder>" -Recurse -File -Force).Count`; macOS: `find "<stary folder>" -type f | wc -l`).
4. **Decyzja osoby:** pokaż skąd i dokąd przenosisz, poczekaj na „tak”.
5. Upewnij się, że folder docelowy jeszcze nie istnieje (inaczej kopia trafi do jego środka). **Skopiuj**, nie przenoś: PowerShell `Copy-Item -LiteralPath "<stary folder>" -Destination "<Dysk>\Mój dysk\Vault <Imię>" -Recurse` (nazwę „Mój dysk” / „My Drive” weź z wykrycia); macOS `cp -R "<stary folder>" "<Dysk>/Mój dysk/Vault <Imię>"`.
6. Policz pliki w nowym miejscu. Liczba ma być równa tej z punktu 3.
7. Dopiero gdy się zgadza: zapytaj osobę, czy usunąć stary folder. Po „tak” usuń go; bez zgody zostaw i zapisz w postępie, że istnieją dwie kopie i która jest aktualna.
8. Zaktualizuj ścieżkę w postępie i w notatce „Mój zestaw AI”.
9. Uprzedź: od teraz Claude otwieramy w nowym miejscu.

### 3. Folder dostępny bez internetu

Dysk Google domyślnie pokazuje pliki „strumieniowo”: część istnieje tylko w chmurze. Obsidian i Claude potrzebują prawdziwych plików na dysku.

- Windows: Eksplorator → prawy przycisk na folderze pracy → **Dostęp offline → Dostępne offline**.
- macOS: Finder → prawy przycisk na folderze → **Dostępne offline**.
- Alternatywa: w ustawieniach Dysku Google przełączyć „Mój dysk” na **kopię lustrzaną** (zajmuje miejsce na cały Dysk).

### 4. Obsidian

1. Zainstaluj (po „tak”).
2. Osoba: uruchom Obsidian → **Otwórz folder jako sejf** (Open folder as vault) → wskaż folder pracy na Dysku.
3. Pokaż osobie trzy rzeczy: notatkę `Start`, wyszukiwarkę (Ctrl/Cmd+O) i to, że `[[podwójne nawiasy]]` to linki między notatkami.

Zasada do przekazania: **jeden komputer naraz.** Jeśli folder jest otwarty w Obsidianie na dwóch komputerach jednocześnie, Dysk Google tworzy kopie plików z dopiskiem „konflikt”. Obsidian w telefonie nie otwiera folderu z Dysku Google; w telefonie notatki można podejrzeć w aplikacji Dysk Google.

### 5. Łączniki Claude: Gmail, Kalendarz Google, Dysk Google

Łączniki to oficjalne połączenia konta Claude z kontem Google. Włącza je osoba, Claude nie ma do nich hasła.

1. Osoba: w oknie rozmowy Claude przycisk **„+” → Łączniki** (albo strona claude.ai/customize/connectors) → włącz **Gmail**, **Google Calendar**, **Google Drive** → zaloguj się w oknie Google i przeczytaj, na co wyrażasz zgodę.
2. Jeśli łączniki nie pojawiają się w tej rozmowie: nowa rozmowa, potem `/starter-kit`.
3. Konto firmowe Google Workspace: może być potrzebna zgoda administratora.

Powiedz osobie wprost:
- Łącznik Gmail potrafi nie tylko czytać, ale też tworzyć szkice i wysyłać. Sprawdź, czy w `CLAUDE.md` osoby jest zasada „przed wysłaniem czegokolwiek pokaż treść i poczekaj na »tak«” (sekcja Bezpieczeństwo). Jeśli osoba nie ma `CLAUDE.md`, powiedz jej tę zasadę wprost i zaproponuj etap 1. Na początek dobrze prosić tylko o szkice.
- W poczcie są dane innych ludzi. Osoba decyduje, czy i które wiadomości powierza usłudze AI; przy danych klientów warto sprawdzić własne obowiązki (RODO, umowy).

## 3a. Sprawdzenie

1. Claude zapisuje notatkę `00 Inbox/Test z Claude.md` z jednym zdaniem. Osoba widzi ją w Obsidianie, dopisuje drugie zdanie. Claude odczytuje plik i cytuje dopisane zdanie.
2. Zapytaj: „Czy mogę na próbę odczytać tematy trzech ostatnich wiadomości i najbliższe wydarzenie z kalendarza?”. Po „tak” podaj **same tematy** i wydarzenie. Osoba potwierdza, że się zgadza. Bez zgody: osoba sama zadaje dowolne pytanie o swoją pocztę.
3. Po sprawdzeniu usuń notatkę testową (za zgodą).

## 3b. rclone: Dokumenty i Arkusze Google (do pominięcia)

**Po co:** zwykłe pliki (md, pdf, docx) Claude czyta prosto z folderu Dysku. Dokumenty, Arkusze i Prezentacje Google są tam tylko skrótami (`.gdoc`, `.gsheet`), których nie da się otworzyć z folderu. rclone czyta ich treść i sięga do plików, które nie są pobrane na komputer.

**Czego nie robi:** rclone nie czyta poczty. Poczta zostaje w łączniku Gmail.

**Decyzja osoby — zakres dostępu:**
- **tylko odczyt** (`drive.readonly`) — zalecane. Claude czyta, niczego nie zmieni ani nie usunie.
- **pełne zarządzanie** (`drive`) — Claude może też wgrywać, przenosić i usuwać pliki na całym Dysku. Jedno błędne polecenie może usunąć dużo. Jeśli osoba to wybiera, dopisz do jej `CLAUDE.md` w sekcji Bezpieczeństwo: „Przed usunięciem albo przeniesieniem plików na Dysku przez rclone pokaż listę i poczekaj na »tak«. Używaj `--dry-run`, zanim wykonasz naprawdę.”

Kroki:

1. Zainstaluj rclone (po „tak”).
2. Utwórz połączenie o nazwie `gdrive`. Otworzy się przeglądarka z ekranem zgody Google; loguje się i zatwierdza osoba. W trybie B to polecenie uruchamia osoba plikiem `.cmd`:

   ```
   rclone config create gdrive drive scope=drive.readonly
   ```

   (dla pełnego zarządzania: `scope=drive`). Jeśli polecenie zada pytania, których nie rozumiesz, przerwij i użyj kreatora `rclone config` krok po kroku według rclone.org/drive. Ten krok jest opisany na podstawie dokumentacji rclone.
3. Po zalogowaniu rclone zapisuje na komputerze klucz dostępu do Dysku (plik `rclone.conf` w folderze ustawień użytkownika). Od tej chwili Claude może czytać Dysk bez ponownego pytania Google. Tego pliku nie pokazuj i nie kopiuj.
4. Ekran zgody pokaże aplikację „rclone”. To wspólny identyfikator rclone, używany przez wiele osób, więc bywa wolniejszy. Własny identyfikator w Google Cloud to temat na później (`docs/pulapki.md`).

Jak Claude czyta Dokument Google (polskie znaki w nazwach psują się w oknie poleceń, dlatego najpewniej po identyfikatorze):

```powershell
[Console]::OutputEncoding = [Text.Encoding]::UTF8
# lista z identyfikatorami; Dokumenty Google widać jako pliki .txt
rclone lsjson gdrive: --max-depth 1 --drive-export-formats txt
# pobranie treści jednego dokumentu do folderu tymczasowego
rclone backend copyid gdrive: <ID> "<folder tymczasowy>/" --drive-export-formats txt
```

Arkusze: `--drive-export-formats csv`. Krótka nazwa bez polskich znaków zadziała też wprost: `rclone cat "gdrive:Folder/Nazwa.txt" --drive-export-formats txt`.

**Sprawdzenie 3b:** `rclone lsf gdrive: --max-depth 1` wypisuje nazwy z Dysku; osoba wskazuje jeden Dokument Google, Claude podaje jego pierwsze zdanie.

## Gdy coś nie działa

- Obsidian pokazuje pusty sejf → wskazano folder wyżej albo niżej niż ten z `CLAUDE.md`.
- Claude nie widzi pliku, który osoba widzi w Eksploratorze → plik jest tylko w chmurze; krok 3 („Dostępne offline”).
- Pojawiły się pliki „(konflikt)” → folder był otwarty na dwóch komputerach; porównaj oba pliki z osobą i zostaw jeden.
- Łącznik odpowiada, że nie ma dostępu → wygasła zgoda; „+” → Łączniki → połącz ponownie.
- `rclone` po dłuższym czasie zgłasza błąd logowania → `rclone config reconnect gdrive:`.

## Jak cofnąć

- Folder pracy: przenieś z powrotem poza Dysk. Programy: odinstaluj w ustawieniach systemu albo `winget uninstall --id <pakiet>`.
- Łączniki: „+” → Łączniki → rozłącz; dodatkowo myaccount.google.com → Bezpieczeństwo → Połączenia z aplikacjami innych firm → usuń dostęp.
- rclone: `rclone config delete gdrive` i to samo miejsce w koncie Google (aplikacja „rclone”).

## Co zapisać w postępie

Ścieżka Dysku i folderu pracy, wersje Obsidianu i Dysku, które łączniki działają (data próby), rclone: zakres i data próby albo „pominięte”.
