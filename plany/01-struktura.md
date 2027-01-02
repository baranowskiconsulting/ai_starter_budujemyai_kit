# Etap 1 — Struktura: Twój CLAUDE.md i folder pracy

**Cel:** osoba ma własny folder pracy z plikiem `CLAUDE.md`, który mówi Claude, kim jest, co tworzy i jak mają razem pracować. To serce zestawu: zasady pracy Borisa Cherny'ego (twórcy Claude Code) w wersji BudujemyAI.

**Ile to trwa:** ok. 25 minut, z czego 10 to rozmowa.

**Co się zmieni na komputerze:** powstanie jeden nowy folder z kilkoma plikami tekstowymi. Nic nie jest instalowane.

## Zanim zaczniesz

Wykryj, czy to już jest: w pliku postępu sprawdź „Folder pracy (vault)”. Jeśli folder istnieje i ma `CLAUDE.md`, zapytaj osobę, czy chce go zostawić, poprawić, czy zrobić od nowa.

**Folder z szybkiego startu.** Zapytaj też, czy osoba założyła już folder pracy plikiem `szybki-start.md` (albo podała jego ścieżkę w pierwszej wiadomości). Jeśli tak:

1. Poproś o ścieżkę i sprawdź, że są w nim `CLAUDE.md`, `Start.md` i `tasks/`. Niczego nie nadpisuj i nie rób wywiadu od nowa.
2. Powiedz, czego temu folderowi brakuje względem pełnego zestawu: notatek `Mój zestaw AI.md` i `Bitwarden – ściąga.md` oraz ich dwóch wierszy w tabeli w `Start.md`. Po „tak” dodaj je z `<zestaw>/szablony/vault/` (pola wypełnij jak w tabeli w kroku 3; wiersze skopiuj z szablonu `Start.md`).
3. Zapisz ścieżkę w postępie jako folder pracy i przejdź do sekcji „Sprawdzenie”. Kroki 1–4 pomiń.

## Kroki

### 1. Wywiad

Zadawaj pytania pojedynczo albo po dwa. Tam, gdzie to pasuje, daj gotowe odpowiedzi do wyboru. Osoba może dyktować albo pisać swobodnie; Ty porządkujesz.

1. **Kim jesteś?** Imię i nazwa firmy albo marki (to trafi do nagłówka).
2. **Czym się zajmujesz i co tworzysz?** Dwa–trzy zdania: produkty, usługi, treści.
3. **Dla kogo?** Klienci albo odbiorcy.
4. **Trzy zadania, które najczęściej chcesz oddawać Claude.** Np. oferty, posty, maile do klientów, analiza umów, strony.
5. **Język i ton treści.** Np. „po polsku, prosto, bez żargonu, na ty”.
6. **Obszary Twojej pracy** (z nich powstaną foldery, najlepiej 3–5). Zaproponuj zestaw na podstawie odpowiedzi 2–4, np. Strategia, Treści, Klienci, Baza wiedzy.
7. **Jak mam Ci tłumaczyć?** „Krok po kroku, jak osobie nietechnicznej” albo „krótko, znam się”.

Po wywiadzie streść odpowiedzi w 5–7 liniach i zapytaj, czy się zgadza.

### 2. Miejsce na folder

- Jeśli Dysk Google na komputerze już działa (wynik rozpoznania): zaproponuj folder wewnątrz „Mój dysk” / „My Drive”, np. `G:\Mój dysk\Vault <Imię>`. Zapytaj o nazwę.
- Jeśli nie: zaproponuj folder w katalogu domowym osoby, np. `C:\Users\<nazwa>\Vault <Imię>` (macOS: `~/Vault <Imię>`). Nie w „Dokumentach”, bo ten folder bywa podpięty pod inną chmurę. W etapie 3 folder przeniesiemy na Dysk Google.

**Decyzja osoby:** powiedz, gdzie powstanie folder i jakie pliki w nim będą (lista z kroku 3). Poczekaj na „tak”, dopiero potem twórz.

Ścieżki ze spacjami i polskimi znakami zawsze bierz w cudzysłów. Folder tworzy się poleceniem `New-Item -ItemType Directory -Path "<ścieżka>"` (macOS: `mkdir -p "<ścieżka>"`). Pliki zapisuj w UTF-8 (zasada 10 ze `SKILL.md`).

### 3. Utwórz pliki z szablonów

Źródło: `<zestaw>/szablony/vault/`. Układ docelowy:

```
<folder pracy>/
  CLAUDE.md
  Start.md
  Mój zestaw AI.md
  Bitwarden – ściąga.md
  00 Inbox/Inbox.md
  01 <Obszar 1>/<Obszar 1>.md
  02 <Obszar 2>/<Obszar 2>.md
  …
  0N Szablony/Szablon notatki.md
  tasks/todo.md
  tasks/lessons.md
```

Wypełnij pola w podwójnych nawiasach klamrowych:

| Pole | Skąd |
|---|---|
| `{{NAZWA}}` | krótka nazwa do nagłówków: marka albo firma, a gdy jej nie ma, imię i nazwisko |
| `{{KTO}}` | pełna odpowiedź 1 (imię, nazwisko, firma, miejscowość) |
| `{{CO_TWORZE}}` | odpowiedź 2: jedno–dwa zdania, od małej litery, zakończone kropką |
| `{{DLA_KOGO}}` | odpowiedź 3, bez kropki na końcu |
| `{{ZADANIA}}` | odpowiedź 4, po przecinku |
| `{{JEZYK_I_TON}}` | odpowiedź 5 |
| `{{POZIOM}}` | odpowiedź 7 |
| `{{DATA}}` | dzisiejsza data, RRRR-MM-DD |
| `{{WIERSZE_OBSZAROW}}` | po jednym wierszu tabeli na obszar: `\| <ikona> <Obszar> \| [[<Obszar>]] \| <co tu jest> \|` (ikona: jeden pasujący emoji) |
| `{{OBSZAR}}`, `{{OPIS_OBSZARU}}`, `{{CO_WKLADAC}}` | w notatce obszaru (`Obszar.md`): nazwa, jedno zdanie o przeznaczeniu, 2–4 przykłady tego, co tu trafia |
| `{{VAULT}}` w „Mój zestaw AI” | pełna ścieżka folderu pracy |
| `{{DEV}}` | „do ustawienia w etapie 5” |
| `{{SKROT_DYKTOWANIA}}` | „skrót ustawisz w etapie 4” |
| wszystkie `{{STAN_…}}` | „jeszcze nie”; prawdziwy stan wpiszesz w etapie 7 |

Nazwy obszarów: krótkie, bez znaków `\ / : * ? " < > |`, różne od Inbox, Szablony, Start, CLAUDE i tasks.

Notatka obszaru powstaje z `szablony/vault/Obszar.md` i trafia do `0N <Obszar>/<Obszar>.md`. `Szablon notatki.md` kopiujesz bez zmian (pola w nawiasach `<…>` zostają dla osoby).

Zasady w `CLAUDE.md` (sekcje Workflow Orchestration, Task Management, Core Principles, Bezpieczeństwo) zostają co do treści. Zmieniasz sekcję „Kontekst”; formy gramatyczne w sekcji Bezpieczeństwo dopasuj do osoby (np. „żebym go zmieniła”). Jeśli osoba chce coś dodać od siebie (np. „zawsze pytaj przed wysłaniem maila”), dopisz to do sekcji Bezpieczeństwo albo Kontekst.

### 4. Pokaż CLAUDE.md i poproś o akceptację

Pokaż osobie **cały plik** (albo poproś, żeby otworzyła go i przeczytała) i wyjaśnij prostymi słowami każdą część. Ten plik będzie wczytywany w każdej rozmowie otwartej w tym folderze, więc osoba ma wiedzieć, co w nim jest:

- **Plan przed działaniem:** przy większym zadaniu Claude najpierw pisze plan i czeka na zgodę.
- **Pomocnicy:** przy dużych zadaniach Claude może rozdzielać pracę na pomocnicze kopie siebie (subagentów). Zużywa to więcej limitu planu.
- **Lekcje:** po każdej poprawce od osoby zapisuje regułę, żeby nie powtórzyć błędu.
- **Sprawdzenie:** zanim powie „gotowe”, sprawdza, że działa.
- **Samodzielne naprawianie:** zgłoszony błąd naprawia bez dopytywania o każdy krok. Jeśli osoba woli, żeby pytał przed każdą zmianą, dopisz to do sekcji Bezpieczeństwo.
- **Bezpieczeństwo:** pilnuje haseł i pyta przed wysłaniem czegokolwiek.

**Decyzja osoby:** akceptuje, poprawia albo dopisuje.

### 5. Pierwsze prawdziwe zadanie

Najpierw zapisz postęp (etap 1 zrobiony; w „Do wrócenia”: próba w nowej rozmowie). Potem, żeby osoba od razu zobaczyła efekt:

1. Poproś, żeby otworzyła **nową rozmowę w swoim folderze pracy**. W aplikacji Claude: zakładka Code → wybór folderu → wskaż utworzony folder. W terminalu: `cd "<folder pracy>"`, potem `claude`.
2. W nowej rozmowie niech najpierw zapyta: „Streść w 3 zdaniach, kim jestem i jak mamy pracować”, a potem zleci najprostsze z trzech zadań z wywiadu.
3. Claude powinien sam z siebie zachować się zgodnie z `CLAUDE.md` (krótki plan, wykonanie, sprawdzenie).
4. Dalszą instalację osoba wznawia w tej nowej rozmowie albo w dowolnej późniejszej, poleceniem `/starter-kit`. Claude, który ją wznawia, pyta, jak poszła próba, i odhacza ją w postępie.

## Sprawdzenie

- W plikach folderu pracy nie został żaden tekst `{{`.
- Każdy link `[[…]]` w `Start.md` wskazuje istniejącą notatkę.
- Nowa rozmowa otwarta w folderze pracy, zapytana „Streść w 3 zdaniach, kim jestem i jak mamy pracować”, odpowiada zgodnie z `CLAUDE.md`. Tę próbę robi osoba; wynik potwierdza przy wznowieniu instalacji.

## Gdy coś nie działa

- Nowa rozmowa nie zna treści `CLAUDE.md` → rozmowa została otwarta w innym folderze. Plik musi leżeć w folderze, w którym otwarto Claude.
- Polskie znaki w plikach wyglądają jak „Ä…” → pliki trzeba zapisać w kodowaniu UTF-8.

## Jak cofnąć

Usuń utworzony folder pracy. Nic poza nim nie powstało.

## Co zapisać w postępie

Ścieżka folderu pracy, lista obszarów, data akceptacji `CLAUDE.md`, które zadanie zrobiono na próbę.
