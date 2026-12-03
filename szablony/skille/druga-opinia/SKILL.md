---
name: druga-opinia
description: Druga opinia od innych modeli AI. Zadaje to samo pytanie Codexowi (OpenAI) i Grokowi (xAI), niezależnie, w pustym folderze tymczasowym, a potem porównuje odpowiedzi z własnym stanowiskiem. Używaj, gdy użytkownik wpisze /druga-opinia albo poprosi o „drugą opinię”, „sprawdź to u innych modeli”, „zapytaj Codexa/Groka”, oraz przy ważnych decyzjach, gdy sam o to poprosi.
argument-hint: "[pytanie albo wskazanie, co ocenić]"
---

# /druga-opinia — to samo pytanie do innych modeli

Cel: zanim użytkownik podejmie ważną decyzję, dostaje niezależne spojrzenie od jednego albo dwóch innych modeli i jasne porównanie. Inne modele tylko odpowiadają. Uruchamiasz je w pustym folderze tymczasowym, z dala od plików użytkownika.

Pytanie: `$ARGUMENTS`. Jeśli puste, ustal je z rozmowy i potwierdź jednym zdaniem.

## Krok 1 — własne stanowisko najpierw

Zapisz swoje stanowisko w 3–6 zdaniach **zanim** przeczytasz odpowiedzi modeli (w rozmowie albo w pliku tymczasowym). Dzięki temu porównanie jest uczciwe.

## Krok 2 — pytanie bez danych wrażliwych

Ułóż jedno samodzielne pytanie: kontekst, o co pytamy, w jakiej formie odpowiedź (np. „werdykt w 1 zdaniu, potem najwyżej 5 punktów uzasadnienia, na końcu ryzyka”).

- Usuń hasła, klucze, dane osobowe i dane klientów. Jeśli pytania nie da się zadać bez nich, powiedz to użytkownikowi i zapytaj, czy na pewno wysyłać.
- Nie podpowiadaj swojego stanowiska w pytaniu.
- **Pokaż użytkownikowi pełną treść pytania i powiedz, dokąd trafi (OpenAI, xAI). Poczekaj na „tak”.** Bez zgody nie wysyłaj.
- Zapisz pytanie do pliku `pytanie.txt` w pustym folderze tymczasowym (UTF-8), żeby oba modele dostały identyczną treść. Po zakończeniu usuń ten folder.

## Krok 3 — sprawdź, które modele są dostępne

```
codex login status
grok -p "OK"
```

- Brak polecenia albo brak logowania → pomiń ten model i powiedz o tym użytkownikowi (jak zalogować: `codex login`, `grok login`). Jedna opinia to też wynik.
- Zalogowanie Groka sprawdzaj prawdziwym `grok -p "OK"`. `grok models` potrafi pisać, że nie jesteś zalogowany, choć wszystko działa.

## Krok 4 — zapytaj oba modele niezależnie

Uruchom oba **w pustym folderze tymczasowym** (nie w folderze z notatkami ani z kodem), żeby modele nie miały dostępu do żadnych plików użytkownika. Równolegle; w tle, jeśli trwa to dłużej niż 2 minuty.

Codex (tylko odczyt, bez zapisywania sesji). PowerShell:

```powershell
$OutputEncoding = New-Object System.Text.UTF8Encoding($false)
Get-Content -Raw -Encoding UTF8 pytanie.txt | codex exec -s read-only --ephemeral --skip-git-repo-check -o codex.txt -
```

macOS / bash: `codex exec -s read-only --ephemeral --skip-git-repo-check -o codex.txt - < pytanie.txt`. Odpowiedź jest w `codex.txt`.

Grok (jedna odpowiedź, bez sieci i bez pomocników):

```
grok --prompt-file pytanie.txt --permission-mode dontAsk --no-subagents --disable-web-search --max-turns 4 --output-format json
```

Odpowiedź jest w polu `text`, a `stopReason` powinno mieć wartość `end_turn`. Pomoc programu nie opisuje dokładnie trybu `dontAsk`; dlatego Grok działa tu w pustym folderze, bez wyszukiwania i z limitem tur, więc nie ma czego zmienić ani odczytać.

Uwagi:
- Flagi zmieniają się między wersjami. Jeśli polecenie zgłasza nieznaną flagę, sprawdź `codex exec --help` i `grok --help`, popraw i powtórz.
- Jeśli wynik Groka ma `stopReason: cancelled` po jednym zdaniu, model próbował użyć narzędzia, na które nikt nie mógł się zgodzić. Uprość pytanie („odpowiedz z własnej wiedzy, bez narzędzi”) i powtórz.
- Jeśli pytanie wymaga świeżych informacji z sieci, powiedz użytkownikowi, że odpowiedzi modeli mogą być nieaktualne, i sprawdź kluczowe fakty sam.

## Krok 5 — porównanie

Przedstaw krótko:

| | Werdykt | Najmocniejszy argument | Zastrzeżenia |
|---|---|---|---|
| Claude (ja) | | | |
| Codex | | | |
| Grok | | | |

Potem:
1. **Gdzie się zgadzamy** (to najpewniejsza część).
2. **Gdzie się różnimy** i od czego zależy, kto ma rację.
3. **Co sprawdziłem w źródle.** Konkretne twierdzenia modeli (liczby, daty, przepisy, nazwy) sprawdź, zanim je powtórzysz. Niesprawdzone oznacz jako niesprawdzone.
4. **Moja rekomendacja po porównaniu** — jedno zdanie. Jeśli zmieniłeś zdanie względem kroku 1, powiedz dlaczego.

Decyzję podejmuje użytkownik.
