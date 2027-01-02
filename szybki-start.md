# Struktura pracy z Claude — plik do wklejenia

**Jak użyć:** otwórz Claude Code (aplikacja Claude, zakładka Code, albo `claude` w terminalu), skopiuj **całą treść tego pliku**, wklej jako wiadomość i wyślij. Claude zada Ci kilka pytań, a potem założy folder pracy z Twoim plikiem zasad. Nic nie jest instalowane, powstaje tylko jeden folder z plikami tekstowymi. Zajmuje to około 15 minut.

To szybka opcja: od razu pracujesz z Claude według sprawdzonych zasad, a resztę zestawu (sejf na hasła, notatki w chmurze, dyktowanie, GitHub) możesz dołożyć później.

Autor struktury: Daniel Baranowski, BudujemyAI. Pełny zestaw (dyktowanie, sejf na hasła, notatki w chmurze, GitHub): https://aistarter.budujemyai.pl

---

## Prośba do Claude

Załóż mi folder pracy do codziennej pracy z Tobą, według opisu poniżej. Prowadź mnie prostym językiem, jedna rzecz na raz.

Zasady na czas zakładania:

- Zanim utworzysz folder albo jakikolwiek plik, powiedz, gdzie i co powstanie, i poczekaj na moje „tak”.
- Niczego nie instaluj i niczego nie zmieniaj poza tym jednym folderem.
- Nie pytaj mnie o hasła ani o dane moich klientów.
- Pliki zapisuj w UTF-8, żeby polskie litery były poprawne.

### Krok 1. Zapytaj mnie o siedem rzeczy

Zadawaj pytania pojedynczo albo po dwa. Mogę odpowiadać swobodnie, Ty porządkujesz.

1. **Kim jestem?** Imię i nazwisko oraz nazwa firmy albo marki.
2. **Czym się zajmuję i co tworzę?** Dwa–trzy zdania.
3. **Dla kogo?** Klienci albo odbiorcy.
4. **Trzy zadania, które najchętniej oddam Claude.** Np. oferty, posty, maile do klientów.
5. **Język i ton moich treści.** Np. „po polsku, prosto, bez żargonu, na ty”.
6. **Obszary mojej pracy.** Zaproponuj 3–5 na podstawie odpowiedzi 2–4 (np. Treści, Klienci, Oferta, Baza wiedzy). Z nich powstaną foldery.
7. **Jak mi tłumaczyć?** „Krok po kroku, jak osobie nietechnicznej” albo „krótko, znam się”.

Na koniec streść moje odpowiedzi w 5–7 liniach i zapytaj, czy się zgadza.

### Krok 2. Uzgodnij miejsce

Zaproponuj folder o nazwie `Vault <moje imię>` w moim katalogu domowym (Windows: `C:\Users\<nazwa>\Vault <Imię>`, macOS: `~/Vault <Imię>`). Nie w „Dokumentach”, bo ten folder bywa podpięty pod chmurę. Zapytaj, czy wolę inne miejsce, np. Dysk Google na komputerze. Jeśli folder o tej nazwie już istnieje, niczego w nim nie zmieniaj i zapytaj mnie o inną nazwę.

Pokaż mi ścieżkę i listę plików z kroku 3. Poczekaj na „tak”.

### Krok 3. Utwórz taki układ

```text
Vault <Imię>/
  CLAUDE.md                      kim jestem i jak pracujemy
  Start.md                       strona główna notatek
  00 Inbox/Inbox.md              szybkie notatki
  01 <Obszar 1>/<Obszar 1>.md    moje obszary pracy (3–5, z wywiadu)
  02 <Obszar 2>/<Obszar 2>.md
  …
  0N Szablony/Szablon notatki.md
  tasks/todo.md                  plany zadań
  tasks/lessons.md               czego Claude się nauczył
```

Foldery obszarów numeruj po kolei od 01. „Szablony” dostają kolejny numer po ostatnim obszarze. Nazwy obszarów: krótkie, bez znaków `\ / : * ? " < > |`, inne niż Inbox, Szablony, Szablon notatki, Start, CLAUDE, tasks, todo i lessons.

Treść plików jest w sekcji „Szablony plików” na końcu. Pola w podwójnych nawiasach klamrowych wypełnij tak:

| Pole | Co wpisać |
|---|---|
| `{{NAZWA}}` | krótka nazwa do nagłówków: sama nazwa marki albo firmy, bez cudzysłowów, a gdy jej nie ma, imię i nazwisko |
| `{{KTO}}` | pełna odpowiedź 1 |
| `{{CO_TWORZE}}` | odpowiedź 2: jedno–dwa zdania, od małej litery, zakończone kropką |
| `{{DLA_KOGO}}` | odpowiedź 3, bez kropki na końcu |
| `{{ZADANIA}}` | odpowiedź 4, po przecinku |
| `{{JEZYK_I_TON}}` | odpowiedź 5 |
| `{{POZIOM}}` | odpowiedź 7 |
| `{{DATA}}` | dzisiejsza data w formacie RRRR-MM-DD |
| `{{WIERSZE_OBSZAROW}}` | po jednym wierszu tabeli na każdy obszar, według wzoru pod tą tabelą |
| `{{OBSZAR}}`, `{{OPIS_OBSZARU}}`, `{{CO_WKLADAC}}` | w notatce obszaru: nazwa, jedno zdanie o przeznaczeniu, lista punktowana 2–4 przykładów tego, co tu trafia |

Wzór wiersza obszaru w `Start.md` (jeden pasujący emoji, nazwa obszaru, link, krótki opis):

```text
| 🪚 Wyceny | [[Wyceny]] | Wyceny i oferty dla klientów |
```

Części pliku `CLAUDE.md` poza sekcją „Kontekst” zostaw bez zmian (jedyny wyjątek opisuje krok 4). Pola w nawiasach ostrych `<…>` w pliku „Szablon notatki” zostają, są dla mnie.

### Krok 4. Pokaż mi CLAUDE.md

Plik jest już zapisany; poprawki, o które poproszę, nanieś w nim od razu. Pokaż cały plik i wyjaśnij prostymi słowami każdą część. Ten plik będziesz czytać na początku każdej rozmowy w tym folderze, więc chcę wiedzieć, co w nim jest:

- **Plan przed działaniem:** przy większym zadaniu najpierw piszesz plan i czekasz na zgodę.
- **Pomocnicy:** przy dużych zadaniach możesz dzielić pracę na pomocnicze kopie siebie. Zużywa to więcej limitu mojego planu.
- **Lekcje:** po każdej mojej poprawce zapisujesz regułę, żeby nie powtórzyć błędu.
- **Sprawdzenie:** zanim powiesz „gotowe”, sprawdzasz, że działa.
- **Samodzielne naprawianie:** zgłoszony błąd naprawiasz bez dopytywania o każdy krok. Zapytaj, czy wolę, żebyś pytał przed każdą zmianą. Jeśli tak, w punkcie „6. Autonomiczne naprawianie błędów” zamień pierwszą linię na: „Gdy dostajesz zgłoszenie błędu: znajdź przyczynę, zaproponuj poprawkę i poczekaj na moje »tak«, zanim cokolwiek zmienisz.”
- **Bezpieczeństwo:** pilnujesz haseł i pytasz przed wysłaniem czegokolwiek w moim imieniu.

Zapytaj, czy akceptuję plik, czy chcę coś zmienić albo dopisać.

### Krok 5. Sprawdź i powiedz, co dalej

Sprawdź i pokaż mi wynik:

- w żadnym utworzonym pliku nie został tekst `{{`,
- każdy link `[[…]]` w `Start.md` i `CLAUDE.md` wskazuje notatkę, która istnieje,
- polskie litery w plikach są poprawne (nie ma znaków typu „Ä…” ani „�”).

Potem powiedz mi, jak zacząć pracę:

1. Otwórz **nową rozmowę w tym folderze**. W aplikacji Claude: zakładka Code → wybór folderu → wskaż `Vault <Imię>`. W terminalu: przejdź do folderu i uruchom `claude`.
2. Zapytaj: „Streść w 3 zdaniach, kim jestem i jak mamy pracować”.
3. Zleć pierwsze proste zadanie z mojej listy.

Jeśli nowa rozmowa nic o mnie nie wie, to znaczy, że została otwarta w innym folderze.

Na koniec powiedz mi jednym zdaniem, że resztę zestawu mogę dołożyć później, i podaj gotową wiadomość do wysłania w Claude Code, z prawdziwą ścieżką mojego folderu:

```text
Przeprowadź mnie przez instalację zestawu z repozytorium https://github.com/baranowskiconsulting/ai_starter_budujemyai_kit etap po etapie. Mam już folder pracy z szybkiego startu: <ścieżka folderu>. Pytaj mnie przed każdą zmianą na komputerze.
```

---

## Szablony plików

### CLAUDE.md

````markdown
# CLAUDE.md — {{NAZWA}}

> Rób tak, jak robią to najlepsi — nie wymyślaj koła na nowo.
> (Struktura oparta o zasady pracy Borisa Cherny'ego, twórcy Claude Code, w wersji BudujemyAI)

## Kontekst

- Kto: **{{KTO}}**
- Czym się zajmuję: {{CO_TWORZE}}
- Dla kogo: {{DLA_KOGO}}
- Do czego najczęściej używam Claude: {{ZADANIA}}
- Język i ton: {{JEZYK_I_TON}}
- Jak mi tłumaczyć: {{POZIOM}}
- Ten folder to moje centrum pracy: plany, notatki, projekty, baza wiedzy → [[Start]]

## Workflow Orchestration

### 1. Plan Mode domyślnie
- Wchodź w tryb planowania przy KAŻDYM nietrywialnym zadaniu (3+ kroki lub decyzje strukturalne)
- Jeśli coś idzie nie tak — ZATRZYMAJ się i zaplanuj od nowa
- Używaj trybu planowania także do weryfikacji, nie tylko do tworzenia
- Pisz szczegółowe specyfikacje z góry, żeby ograniczyć niejednoznaczność

### 2. Strategia subagentów
- Używaj subagentów swobodnie, żeby utrzymać czysty główny kontekst
- Deleguj research, eksplorację i równoległe analizy do subagentów
- Przy złożonych problemach rzucaj więcej mocy obliczeniowej przez subagentów
- Jedno zadanie na jednego subagenta — skupiona egzekucja

### 3. Pętla samodoskonalenia
- Po KAŻDEJ korekcie ode mnie: zaktualizuj [[tasks/lessons|tasks/lessons.md]] o wzorzec błędu
- Pisz dla siebie reguły, które zapobiegają powtórzeniu tego samego błędu
- Bezwzględnie iteruj na tych lekcjach, aż spadnie liczba pomyłek
- Przeglądaj lekcje na początku sesji dla danego projektu

### 4. Weryfikacja przed „gotowe”
- Nigdy nie oznaczaj zadania jako ukończone bez udowodnienia, że działa
- Porównuj zachowanie przed i po zmianach, gdy to istotne
- Zadaj sobie pytanie: „Czy wymagający fachowiec by to zaakceptował?”
- Uruchamiaj testy, sprawdzaj logi, wykazuj poprawność

### 5. Wymagaj elegancji (z umiarem)
- Przy nietrywialnych zmianach: zatrzymaj się i zapytaj „czy jest bardziej eleganckie rozwiązanie?”
- Jeśli poprawka wygląda na prowizorkę: „Wiedząc wszystko, co wiem teraz, wdróż eleganckie rozwiązanie”
- Pomijaj to przy prostych, oczywistych poprawkach — nie przekombinuj
- Kwestionuj własną pracę, zanim ją zaprezentujesz

### 6. Autonomiczne naprawianie błędów
- Gdy dostajesz zgłoszenie błędu: po prostu je napraw. Nie proś o prowadzenie za rękę
- Wskaż logi, błędy, nieudane testy — i rozwiąż je
- Zero przełączania kontekstu po mojej stronie

## Task Management

1. **Najpierw plan**: zapisz plan w [[tasks/todo|tasks/todo.md]] jako listę odhaczalnych punktów
2. **Zweryfikuj plan**: potwierdź przed rozpoczęciem realizacji
3. **Śledź postęp**: odhaczaj punkty na bieżąco
4. **Wyjaśniaj zmiany**: krótkie podsumowanie na każdym etapie
5. **Dokumentuj wyniki**: dodaj sekcję „Review” w [[tasks/todo|tasks/todo.md]]
6. **Zbieraj lekcje**: aktualizuj [[tasks/lessons|tasks/lessons.md]] po korektach

## Core Principles

- **Prostota przede wszystkim**: każda zmiana tak prosta, jak to możliwe. Minimalny wpływ na resztę.
- **Zero lenistwa**: szukaj przyczyn źródłowych. Żadnych tymczasowych łatek.
- **Minimalny zasięg zmian**: dotykaj tylko tego, co konieczne.

## Bezpieczeństwo

- **Sekrety nigdy w czacie i nigdy w notatkach.** Hasła, klucze i kody trzymam w menedżerze haseł (np. Bitwarden). W notatkach zapisuj tylko, GDZIE leży sekret (np. „menedżer haseł: wpis Hosting”), nigdy jego treść.
- Jeśli wkleję hasło albo klucz do rozmowy: nie powtarzaj go i przypomnij mi o jego zmianie.
- Przed wysłaniem czegokolwiek w moim imieniu (mail, post, publikacja, płatność) pokaż mi treść i poczekaj na „tak”.
- Dane moich klientów (nazwiska, maile, umowy) wklejaj do narzędzi AI tylko wtedy, gdy to potrzebne do zadania, i nigdy do narzędzi, których nie wskazuję wprost.
````

### Start.md

````markdown
---
title: "Start"
created: {{DATA}}
tags:
  - dashboard
---

# 🏠 {{NAZWA}} — Start

> [!abstract] O mnie
> **{{KTO}}** — {{CO_TWORZE}}
> Dla kogo: **{{DLA_KOGO}}**.

## Nawigacja

| Obszar | Wejście | Co tu jest |
|---|---|---|
| 📥 Inbox | [[Inbox]] | Szybkie notatki do przetworzenia |
{{WIERSZE_OBSZAROW}}
| 📋 Szablony | [[Szablon notatki]] | Gotowe formatki |
| ✅ Zadania | [[tasks/todo\|todo]] · [[tasks/lessons\|lessons]] | Plan pracy i lekcje |

## Zasady pracy

Zasady współpracy z Claude opisane są w [[CLAUDE]] — plan przed działaniem, weryfikacja przed „gotowe”, lekcje po każdej korekcie.

## Jak pracuję z Claude

```mermaid
graph LR
    A[💡 Pomysł lub zadanie] --> B[🗣️ Opisuję, czego potrzebuję]
    B --> C[📝 Claude pisze plan]
    C --> D[✅ Zatwierdzam]
    D --> E[⚙️ Claude wykonuje i sprawdza]
    E --> F[📚 Lekcje i notatki]
    F --> A
```
````

### 00 Inbox/Inbox.md

````markdown
---
title: "Inbox"
created: {{DATA}}
tags:
  - inbox
---

# 📥 Inbox

> [!tip]
> Wrzucaj tu wszystko, co wpadnie do głowy: pomysły, zadania, linki. Raz w tygodniu poproś Claude: „Uporządkuj mój Inbox: co jest zadaniem, co notatką, co do wyrzucenia”.

-
````

### 0N <Obszar>/<Obszar>.md (po jednym na każdy obszar)

````markdown
---
title: "{{OBSZAR}}"
created: {{DATA}}
tags:
  - obszar
---

# {{OBSZAR}}

{{OPIS_OBSZARU}}

## Co tu trafia

{{CO_WKLADAC}}

Powiązane: [[Start]]
````

### 0N Szablony/Szablon notatki.md

````markdown
---
title: "<tytuł>"
created: <RRRR-MM-DD>
tags:
  - <temat>
---

# <tytuł>

## O co chodzi
<2–3 zdania>

## Najważniejsze punkty
-

## Co z tego wynika dla mnie
-

Powiązane: [[Start]]
````

### tasks/todo.md

````markdown
---
title: "Todo"
created: {{DATA}}
tags:
  - tasks
---

# tasks/todo.md

> [!info]
> Plan pracy zapisywany PRZED rozpoczęciem realizacji. Odhaczaj na bieżąco.
> Po zakończeniu zadania dodaj sekcję **Review** z podsumowaniem zmian.

Statusy: `[x]` zrobione i sprawdzone · `[~]` w toku · `[ ]` do zrobienia · `[-]` porzucone (z powodem).

Format zadania:

```markdown
### <nazwa zadania> (RRRR-MM-DD)
- [ ] 1. <krok>
- [ ] 2. <krok>
- **Review**: <co zrobiono, jak sprawdzono, co zostało>
```

## Aktualny plan

````

### tasks/lessons.md

````markdown
---
title: "Lessons"
created: {{DATA}}
tags:
  - tasks
  - lessons
---

# tasks/lessons.md

> [!tip]
> Po KAŻDEJ korekcie: dopisz tutaj wzorzec błędu i regułę, która zapobiegnie jego powtórzeniu. Najnowsze na górze.

Format wpisu:

```markdown
### RRRR-MM-DD — <czego dotyczyło> (korekta: <kto>)
- Co poszło nie tak: <konkretnie, co zrobiłem i co usłyszałem w odpowiedzi>
- Reguła na przyszłość:
  1. <reguła, którą da się sprawdzić>
```
````
