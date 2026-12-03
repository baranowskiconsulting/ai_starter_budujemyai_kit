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

- **Sekrety nigdy w czacie i nigdy w notatkach.** Hasła, klucze i kody trzymam w Bitwardenie. W notatkach zapisuj tylko, GDZIE leży sekret (np. „Bitwarden: wpis Hosting”), nigdy jego treść.
- Jeśli wkleję hasło albo klucz do rozmowy: nie powtarzaj go i przypomnij mi o jego zmianie.
- Przed wysłaniem czegokolwiek w moim imieniu (mail, post, publikacja, płatność) pokaż mi treść i poczekaj na „tak”.
- Dane moich klientów (nazwiska, maile, umowy) wklejaj do narzędzi AI tylko wtedy, gdy to potrzebne do zadania, i nigdy do narzędzi, których nie wskazuję wprost.
