# Etap 7 — Płynna praca: handoff, pamięć i nawyki

**Cel:** narzędzia już są. Ten etap dodaje to, co sprawia, że praca z Claude nie urywa się między rozmowami i nie zależy od pamięci osoby: polecenie `/handoff`, plik `STAN.md` dla każdego projektu i notatkę „Mój zestaw AI”.

**Ile to trwa:** ok. 15 minut.

**Co się zmieni:** jeden skill w `~/.claude/skills/`, uzupełniona notatka w folderze pracy. Nic nie jest instalowane.

## Kroki

### 1. Skill `/handoff`

1. Sprawdź, czy `~/.claude/skills/handoff/` już istnieje; jeśli tak, nie nadpisuj bez pytania. Skopiuj `<zestaw>/szablony/skille/handoff/` do `~/.claude/skills/handoff/` (po „tak”). Skill będzie wczytywany w każdej nowej rozmowie.
2. Wyjaśnij osobie problem, który rozwiązuje: każda rozmowa z Claude ma ograniczoną długość, a nowa rozmowa nie pamięta poprzedniej. `/handoff` zapisuje stan pracy do pliku `STAN.md` i podaje gotowe zdanie do wklejenia w nowej rozmowie.
3. Kiedy używać: na koniec dłuższej pracy, gdy rozmowa robi się długa, przed przerwą na kilka dni.

### 2. Trzy miejsca, w których żyje wiedza

Pokaż osobie prostą mapę:

| Co | Gdzie | Kto pisze |
|---|---|---|
| Kim jestem i jak pracujemy | `CLAUDE.md` w folderze pracy | osoba z Claude, rzadko |
| Co robimy teraz i co dalej | `tasks/todo.md` oraz `STAN.md` projektu | Claude, na bieżąco |
| Czego się nauczyliśmy | `tasks/lessons.md` | Claude po każdej korekcie |

Claude ma też własną pamięć między rozmowami (zapisuje w niej trwałe ustalenia), ale jest ona przypisana do folderu, w którym otwarto rozmowę. Dlatego: **Claude zawsze otwieramy w folderze pracy albo w folderze projektu**, nie „gdziekolwiek”.

### 3. Notatka „Mój zestaw AI”

Uzupełnij `Mój zestaw AI.md` w folderze pracy prawdziwymi danymi z pliku postępu:

- ścieżki: folder pracy, folder projektów;
- skrót dyktowania (LocalVoice albo Handy);
- stan każdego narzędzia: „działa od RRRR-MM-DD” albo „pominięte”;
- wiersze narzędzi pominiętych usuń albo zostaw z dopiskiem „do zrobienia: `/starter-kit N`”.

Jeśli osoba używa innego menedżera haseł niż Bitwarden, popraw wiersz w tabeli i linię „Hasła” oraz zaproponuj usunięcie notatki `Bitwarden – ściąga.md` i jej wiersza w `Start.md`.

Bez haseł. Tabela „Logowania, które wygasają” zostaje: to pierwsze miejsce, do którego osoba zajrzy, gdy coś przestanie działać.

### 4. Nawyki (5 minut rozmowy)

Przejdź z osobą listę „Moje nawyki pracy” z notatki i przy każdym punkcie podaj jeden przykład z jej branży:

1. Dyktuję polecenie w czterech częściach.
2. Przy większym zadaniu najpierw plan i moje „tak”.
3. Proszę o dowód, że działa.
4. Poprawiam raz: Claude zapisuje regułę.
5. Ważne decyzje: `/druga-opinia`.
6. Koniec pracy: `/handoff`.
7. Jeden komputer naraz w folderze pracy.

### 5. Kopie

Powiedz tylko o tym, co osoba naprawdę ma:

- Notatki: na Dysku Google (Dysk trzyma też poprzednie wersje plików przez 30 dni). Bez etapu 3 notatki są tylko na komputerze: zaproponuj inną kopię.
- Projekty: na GitHubie, prywatnie (jeśli był etap 5).
- Hasła: w menedżerze haseł; hasło główne na kartce.

## Sprawdzenie

1. W nowej rozmowie otwartej w folderze pracy osoba prosi: „Przeczytaj plik postępu `~/.claude/starter-kit-postep.md` i powiedz mi w trzech zdaniach, co już mam”, a potem wpisuje `/handoff instalacja zestawu`.
2. Powstaje `tasks/stan/instalacja-zestawu.md` (albo STAN w folderze projektu) bez haseł, z sekcją „Następne kroki”.
3. Osoba otwiera kolejną rozmowę, wkleja zdanie startowe z raportu, a Claude poprawnie streszcza stan.

## Gdy coś nie działa

- `/handoff` „nie istnieje” → skille wczytują się na starcie rozmowy; otwórz nową.
- Claude w nowej rozmowie nic nie wie o projekcie → rozmowa otwarta w innym folderze niż poprzednia.

## Jak cofnąć

Usuń `~/.claude/skills/handoff/`. Notatki zostają.

## Co zapisać w postępie

Data instalacji skilla, data próby `/handoff`, data uzupełnienia notatki „Mój zestaw AI”.
