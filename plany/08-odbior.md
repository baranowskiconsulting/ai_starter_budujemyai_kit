# Etap 8 — Odbiór: próba całego zestawu

**Cel:** jedno prawdziwe zadanie przechodzi przez cały zestaw, od dyktowania do zapisanej notatki. Osoba widzi, że wszystko działa razem, i wie, jak zaczynać każdy kolejny dzień pracy.

**Ile to trwa:** ok. 20 minut.

**Co się zmieni:** nic nie jest instalowane. Powstaje jedna notatka i, jeśli jest GitHub, jeden commit.

## Zanim zaczniesz

Przeczytaj plik postępu. Próbę dopasuj do tego, co osoba ma. Kroki dla pominiętych narzędzi opuść.

## Próba

Rozmowa otwarta **w folderze pracy** osoby.

1. **Dyktowanie.** Osoba dyktuje przez LocalVoice (na Macu przez Handy) prawdziwe zadanie ze swojej listy, w czterech częściach (kontekst, zadanie, format, po czym poznam, że dobre).
2. **Plan.** Claude zapisuje plan w `tasks/todo.md` i czeka na „tak”.
3. **Wykonanie i sprawdzenie.** Claude wykonuje zadanie i pokazuje, jak sprawdził wynik.
4. **Poczta albo kalendarz** (jeśli są łączniki). Jedno pytanie na danych osoby, np. „Czy w tym tygodniu mam spotkanie związane z tym zadaniem?”. Bez wysyłania czegokolwiek.
5. **Druga opinia** (jeśli jest Codex albo Grok). `/druga-opinia` na jednej decyzji z zadania.
6. **Notatka.** Wynik trafia do właściwego folderu obszaru; osoba widzi go w Obsidianie.
7. **Korekta.** Poproś osobę o jedną prawdziwą uwagę do wyniku. Claude poprawia i zapisuje regułę w `tasks/lessons.md`.
8. **GitHub** (jeśli jest). W repozytorium próbnym: mała zmiana w `README.md`, commit i wysyłka na prośbę osoby.
9. **Zamknięcie.** Claude dopisuje **Review** w `tasks/todo.md`; osoba wpisuje `/handoff`.

## Raport końcowy

Pokaż osobie krótkie podsumowanie:

| Element | Stan |
|---|---|
| CLAUDE.md i folder pracy | ścieżka |
| Bitwarden | jest / własny menedżer |
| Obsidian + Dysk Google | działa / pominięte |
| Gmail, Kalendarz, Dysk w Claude | działa / pominięte |
| rclone | zakres / pominięte |
| Dyktowanie (LocalVoice albo Handy) | skrót |
| GitHub | nazwa użytkownika, folder projektów |
| Codex / Grok | działa / pominięte |
| `/handoff`, `/druga-opinia` | działa |

Pod tabelą:
- **Do wrócenia:** lista pominiętych etapów z poleceniem `/starter-kit N`.
- **Jak zaczynać każdy dzień:** otwórz Claude w folderze pracy → podyktuj, co chcesz zrobić.
- **Gdy coś przestanie działać:** notatka „Mój zestaw AI”, tabela logowań.

## Porządki (za zgodą)

- Usuń pliki `Zainstaluj-*.cmd` z folderu Pobrane.
- Usuń notatki testowe z `00 Inbox`.
- Folder zestawu (`~/.claude/skills/starter-kit/`) może zostać: pozwala wrócić do pominiętych etapów. Zajmuje ok. 2 MB.

## Sprawdzenie

- W `tasks/todo.md` jest zadanie z Review.
- W `tasks/lessons.md` jest pierwszy wpis.
- Notatka z wynikiem istnieje i jest widoczna w Obsidianie.
- Plik postępu ma wszystkie etapy oznaczone „zrobione” albo „pominięte”, z datami.

## Jak cofnąć

Etap niczego nie instaluje. Notatkę z próby i commit próbny osoba może zostawić albo usunąć. Usunięcie całego zestawu: `README.md`, sekcja „Aktualizacja i usunięcie”.

## Co dalej (tylko informacja, bez instalowania)

- Strona zestawu (`<zestaw>/strona/index.html`) ma sekcję „Co dalej”: Claude w telefonie, Claude w przeglądarce Chrome, wtyczka do Obsidianu, własny serwer.
- Uwagi do zestawu i pytania: budujemyai.pl.
