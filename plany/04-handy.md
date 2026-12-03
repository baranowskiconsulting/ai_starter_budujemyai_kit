# Etap 4 — Handy: dyktowanie zamiast pisania

**Cel:** osoba przytrzymuje skrót klawiszowy, mówi, puszcza, a tekst pojawia się tam, gdzie stoi kursor: w oknie Claude, w mailu, w komunikatorze. Mówimy 3–4 razy szybciej, niż piszemy, a dłuższe polecenie to lepszy wynik.

**Ile to trwa:** ok. 15 minut (w tym pobranie modelu, kilkaset MB).

**Co się zmieni:** jeden nowy program działający w tle. Handy jest darmowy, ma otwarty kod i rozpoznaje mowę **na komputerze**, bez wysyłania nagrań do internetu.

| Skąd | Polecenie | Kto utrzymuje |
|---|---|---|
| Strona producenta | handy.computer albo github.com/cjpais/Handy/releases | autor Handy |
| winget (Windows) | `winget install --id cjpais.Handy -e --source winget` | społeczność (nie autor) |
| Homebrew (macOS) | `brew install --cask handy` | społeczność (nie autor) |

Powiedz osobie o tej różnicy i daj wybór: pobranie ze strony autora albo menedżer pakietów.

## Zanim zaczniesz

Wykryj, czy Handy już jest (rozpoznanie). Zapytaj, czy osoba ma mikrofon: wbudowany w laptopa wystarczy, słuchawki z mikrofonem dają lepszy wynik.

## Kroki

### 1. Instalacja

Po „tak”, zgodnie z trybem ze `SKILL.md`. Przy pierwszym uruchomieniu:

- Windows: jeśli system zapyta o dostęp do mikrofonu, osoba się zgadza.
- macOS: Ustawienia systemowe → Prywatność i ochrona → **Mikrofon** oraz **Dostępność** → włącz Handy. Bez „Dostępności” Handy nie wklei tekstu.

### 2. Ustawienia (klika osoba w oknie Handy; Claude mówi, gdzie)

Nazwy opcji mogą się różnić między wersjami. Jeśli ekran wygląda inaczej, poproś o zrzut.

1. **Model.** Do polskiego: **Parakeet V3** (szybki, wiele języków) albo **Whisper** (wolniejszy, bardzo dokładny). Model z „EN” w nazwie jest tylko do angielskiego: po polsku wyjdą bzdury.
2. **Język:** polski albo automatyczne wykrywanie. Jeśli osoba mówi też w innych językach, niech doda je do listy.
3. **Mikrofon:** ten, którego naprawdę używa.
4. **Skrót.** Domyślnie Ctrl+Spacja (Windows) albo Option+Spacja (macOS). Tryb **przytrzymaj i mów**: trzymasz, mówisz, puszczasz.
5. **Uruchamiaj przy starcie systemu:** włączone. **Startuj zminimalizowany:** włączone. Handy ma siedzieć w zasobniku przy zegarze.

Nie zmieniaj ustawień Handy przez edycję jego plików. Ustawia je osoba w oknie programu.

### 3. Pierwsza próba

1. Osoba klika w pole wiadomości w Claude.
2. Przytrzymuje skrót i mówi: „Napisz jedno zdanie o tym, czym się zajmuję.” Puszcza.
3. Tekst pojawia się w polu. Enter.

Pierwsze rozpoznanie po uruchomieniu trwa dłużej, bo model się wczytuje.

### 4. Jak dyktować polecenie

Przekaż osobie schemat czterech części. Niech powie go własnymi słowami na jednym ze swoich zadań:

1. **Kontekst** — „Piszę do klienta, który od miesiąca nie odpowiada na ofertę…”
2. **Zadanie** — „…napisz krótkiego maila z przypomnieniem…”
3. **Format** — „…najwyżej pięć zdań, na ty, bez nacisku…”
4. **Po czym poznam, że dobre** — „…ma kończyć się jednym konkretnym pytaniem.”

Dwie rady: mów pełnymi zdaniami, tak jak do człowieka, i nie poprawiaj literówek po dyktowaniu, Claude zrozumie. Jeśli Handy stale myli jakieś słowo (nazwę firmy, nazwisko), można je dodać w ustawieniach do słów własnych.

## Sprawdzenie

- Osoba podyktowała do Claude polecenie złożone z czterech części i dostała odpowiedź.
- Handy jest w zasobniku systemowym i wystartuje sam po ponownym uruchomieniu komputera (ustawienie włączone).

## Gdy coś nie działa

- Nic się nie wkleja → macOS: brak zgody „Dostępność”. Windows: Handy nie wkleja do programów uruchomionych „jako administrator”.
- Wkleja się angielski bełkot → wybrany model tylko do angielskiego.
- Skrót robi coś innego (np. zmienia język klawiatury) → wybierz inny skrót, np. lewy Ctrl+Spacja albo prawy Alt.
- Cisza w nagraniu → wybrany zły mikrofon.

## Jak cofnąć

Odinstaluj Handy w ustawieniach systemu albo `winget uninstall --id cjpais.Handy`. Modele leżą w folderze danych programu i znikają razem z nim albo można je usunąć w oknie Handy.

## Co zapisać w postępie

Wersja Handy, wybrany model, skrót, data udanej próby. Skrót wpisz też do notatki „Mój zestaw AI”.
