---
name: handoff
description: Przekazanie pracy do nowej sesji. Jednym ruchem zapisuje albo aktualizuje STAN.md projektu, odhacza tasks/todo.md i aktualizuje pamięć, a na końcu podaje gotową wiadomość startową do nowej rozmowy. Używaj, gdy użytkownik wpisze /handoff albo poprosi o „handoff”, „przekazanie do nowej sesji”, „zapisz stan, bo kończy się kontekst”, „kończymy na dziś, zapisz gdzie jesteśmy”.
argument-hint: "[projekt lub dodatkowe uwagi]"
---

# /handoff — przekazanie pracy do nowej sesji

Cel: nowa rozmowa ma przejąć pracę **bez tej rozmowy**, tylko z plików. Pisz tak, jakby czytał to ktoś, kto tej rozmowy nie widział.

Argumenty (opcjonalne): `$ARGUMENTS` — nazwa projektu i/lub uwagi. Jeśli podane, rozstrzygają.

Zakres: dokładnie trzy zapisy (STAN.md, todo, pamięć) + sprawdzenie + raport. Nie commituj, nie wdrażaj, nie publikuj, nie zmieniaj kodu ani treści projektu.

`<folder pracy>` = folder, w którym działa ta sesja (ten z `CLAUDE.md`). Ścieżki do plików w nim zapisuj względnie, żeby działały też na innym komputerze.

## Krok 0 — ustal projekt i folder

- Projekt = to, nad czym realnie pracowano w tej rozmowie.
- Folder projektu = główny folder tej pracy (ten z README, kodem albo źródłami). STAN.md ląduje w nim.
- Praca bez własnego folderu (porządki, konfiguracja, research) → `<folder pracy>/tasks/stan/<nazwa-projektu>.md`.
- Kilka niezależnych projektów w rozmowie → osobny STAN dla każdego, który się realnie posunął.
- Nie pytaj użytkownika, chyba że naprawdę nie da się ustalić projektu.

## Krok 1 — STAN.md

Jeśli plik istnieje, najpierw go przeczytaj. Potem **przepisz w całości jako aktualny stan** (to nie dziennik; historia jest w todo.md):

- zachowaj wcześniejsze decyzje, chyba że w tej rozmowie je zmieniono (wtedy podmień, z datą zmiany na początku linii),
- wykonane „Następne kroki” przenieś do „Zrobione” (skrótowo), nieaktualne usuń,
- najwyżej ok. 150 linii; konkret zamiast ogólników: ścieżki, polecenia, nazwy plików, liczby,
- sekcje bez treści usuń (nie zostawiaj „brak”),
- daty zawsze pełne (RRRR-MM-DD), nigdy „wczoraj” ani „w przyszłym tygodniu”,
- przy każdej decyzji zaznacz, kto ją podjął:
  - `(Właściciel)` — decyzja użytkownika albo jego klienta,
  - `(Claude)` — wybór czysto techniczny, nie wymaga zgody,
  - `(Claude — do potwierdzenia)` — Twój wybór, który dotyka klienta, pieniędzy, treści albo zakresu,
- pytanie, które **blokuje** dalszą pracę → pierwszy punkt „Następnych kroków”: „Zapytaj o <X> — bez tego nie zaczynaj <Y>”; pytanie nieblokujące → tylko „Czeka na mnie”.

**Bezpieczeństwo:** żadnych sekretów (hasła, klucze, kody). Tylko informacja, GDZIE leżą (ścieżka pliku, wpis w Bitwardenie).

Szablon:

```markdown
---
title: "STAN — <nazwa projektu>"
updated: <RRRR-MM-DD>
tags:
  - stan
---

# STAN — <nazwa projektu>

Aktualizacja: <RRRR-MM-DD> · Ostatnia sesja: <1 zdanie, co w niej zrobiono>

## Cel
<1–2 zdania: co budujemy, dla kogo, po czym poznamy, że gotowe>

## Gdzie co leży
- `<ścieżka>` — <co to jest>
- Uruchomienie / podgląd: <polecenie>
- Weryfikacja: <jak sprawdzić, że działa>

## Zrobione
- ...

## Decyzje (i DLACZEGO)
- <RRRR-MM-DD> <decyzja> — bo <powód>. Odrzucone: <alternatywa i czemu>. (Właściciel | Claude — do potwierdzenia)

## W toku
- <co jest zaczęte i w jakim stanie; co może być teraz niespójne>

## Następne kroki
1. <pierwszy krok — na tyle konkretny, żeby nowa rozmowa mogła od niego zacząć>
2. ...

## Czeka na mnie / otwarte pytania
- ...

## Pułapki
- <co łatwo zepsuć, czego nie robić, na czym już się poślizgnęliśmy>
```

## Krok 2 — todo

- Plik: `tasks/todo.md` w folderze projektu; jeśli go nie ma → `<folder pracy>/tasks/todo.md`.
- Znajdź sekcję projektu (`### <projekt> (<data>)`; daty w nagłówku nie zmieniaj). Jeśli jej nie ma, dodaj nową na górze `## Aktualny plan`.
- Statusy:
  - `[x]` — zrobione w tej rozmowie **i sprawdzone**,
  - `[ ]` + „(niesprawdzone: …)” — zrobione bez sprawdzenia,
  - `[~]` — w toku,
  - `[ ]` + „(wstrzymane RRRR-MM-DD: powód)” — świadomie odłożone,
  - `[-] ~~treść~~ — porzucone: powód` — już nie robimy.
- Treści istniejących punktów nie przepisuj; zmianę zakresu opisz w dopisku.
- Pracę zrobioną w tej rozmowie, której nie było w todo, dopisz jako `[x]`.
- Dopisz brakujące zadania z „Następnych kroków” i „Czeka na mnie” jako `[ ]`.
- Na końcu sekcji jedna linia `- **Handoff (RRRR-MM-DD)**: <1–2 zdania> → stan: <link do STAN.md>`. Poprzednią linię Handoff tej sekcji podmień, nie dokładaj kolejnej.
- Jeśli wszystkie punkty sekcji są `[x]` (projekt skończony), zamiast linii Handoff dodaj **Review**.
- Edytuj tylko sekcję tego projektu.

## Krok 3 — pamięć

Jeśli ta sesja ma katalog pamięci (opisany w Twoich instrukcjach systemowych), zaktualizuj w nim plik o tym projekcie; nowy twórz tylko, gdy żadnego nie ma.

- W pamięci tylko to, co trwałe: czym jest projekt i gdzie leży, po co powstaje, 1–3 zasady, których nie wolno złamać, oraz linia:
  `Bieżący stan: <ścieżka do STAN.md> — czytaj na starcie pracy nad projektem.`
- Postęp, pełna lista decyzji i następne kroki zostają w STAN.md. Nie powielaj ich.
- Jeśli sesja nie ma katalogu pamięci, pomiń ten krok i napisz o tym w raporcie.

## Krok 4 — sprawdzenie (zanim zgłosisz koniec)

- Przeczytaj STAN.md ponownie: czy osoba bez tej rozmowy wiedziałaby, od czego zacząć i dlaczego jest tak, jak jest?
- Sprawdź, że każda ścieżka z „Gdzie co leży” istnieje.
- Jeśli polecenie z „Weryfikacja” jest szybkie i niczego nie zmienia, uruchom je i porównaj wynik z tym, co napisałeś.
- Przeszukaj STAN.md pod kątem sekretów (`token|hasł|password|api.?key|secret`): nazwy wolno, wartości nie.
- Sprawdź, że todo.md ma nienaruszoną strukturę (nagłówki, pola wyboru).

## Krok 5 — raport (krótko)

1. Co zapisano: linki do plików.
2. Następny krok w jednym zdaniu.
3. Gotowa wiadomość do wklejenia w nowej rozmowie, w bloku kodu:

   ```text
   Kontynuujemy projekt <nazwa>. Przeczytaj <ścieżka do STAN.md> i zacznij od pierwszego punktu w „Następne kroki”. Najpierw krótko potwierdź, jak rozumiesz stan.
   ```

4. W jakim folderze otworzyć nową rozmowę: folder pracy tej sesji, bo z niego wczytuje się CLAUDE.md i do niego przypisana jest pamięć.
