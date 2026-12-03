# Pułapki

Rzeczy, na których poślizgnęliśmy się przy budowie własnego zestawu. Każda kosztowała kilka godzin. Czytaj, zanim zaczniesz kombinować.

## Windows i aplikacja Claude

**Program zainstalowany przez Claude „znika”.** W aplikacji Claude na Windows (zakładka Code) polecenia Claude działają w odizolowanym pojemniku. Wszystko, co zapisują w folderach `AppData` użytkownika (instalatory „dla bieżącego użytkownika”, `npm install -g`, pliki ustawień), ląduje w kopii widocznej tylko dla Claude. Osoba uruchamia program z menu Start i go nie ma, albo ma starą wersję.
- Jak rozpoznać: ścieżka programu zawiera `Packages\Claude_…\LocalCache`.
- Co robić: instalacje i logowania uruchamia osoba plikiem `.cmd` z folderu Pobrane (opis w `SKILL.md`). Ustawienia programów zmienia w ich oknach, nie przez edycję plików.
- Czego nie dotyczy: katalogu domowego poza `AppData` (`.claude`, `.codex`, `.grok`, Pobrane), Dysku Google, innych dysków.

**Polskie litery w plikach zamieniają się w „Ä…”.** `Get-Content` i `Set-Content` w PowerShell 5.1 czytają i zapisują w starym kodowaniu Windows. Pliki notatek czytaj i zapisuj jako UTF-8 bez BOM.

**Plik `.cmd` nie działa albo wypisuje krzaki.** Plik musi mieć końce linii CRLF i komentarze bez polskich znaków (albo `chcp 65001` na początku).

**Świeżo zainstalowany program „nie jest rozpoznawany”.** Okno poleceń Claude pamięta listę ścieżek z chwili uruchomienia. Odśwież ją (`SKILL.md`) albo użyj pełnej ścieżki. W ostateczności: zamknij i otwórz Claude.

**Okno „Czy chcesz zezwolić…” (UAC) się nie pojawia.** Zwykle jest schowane za innymi oknami i miga na pasku zadań.

**Konto bez praw administratora.** Część instalatorów (Dysk Google, Git) poprosi o hasło administratora. Jeśli osoba go nie zna, to jest komputer zarządzany przez kogoś innego: zasada 7 w `SKILL.md`.

## Dysk Google i Obsidian

**Litera dysku i nazwa folderu są różne na różnych komputerach** (`G:\Mój dysk`, `H:\My Drive`, na macOS `~/Library/CloudStorage/GoogleDrive-…`). Zawsze wykrywaj, nigdy nie zakładaj. Ścieżki w cudzysłowie; w PowerShell do czytania i przenoszenia `-LiteralPath`, do tworzenia folderu `New-Item -Path`.

**Pliki „są”, ale nie da się ich odczytać.** W trybie strumieniowym Dysk pokazuje pliki, które leżą tylko w chmurze. Folder pracy oznacz jako „Dostępne offline”.

**Skróty `.gdoc`, `.gsheet` nie są plikami.** Otwarcie z dysku kończy się błędem. Treść czyta się przez łącznik Dysku w Claude albo przez rclone (etap 3b).

**Kopie „(konflikt)” i podwojone pliki w `.obsidian`.** Folder był otwarty w Obsidianie na dwóch komputerach naraz. Zasada: jeden komputer naraz.

**Zmiana ścieżki folderu pracy „kasuje” pamięć Claude.** Pamięć i historia rozmów Claude są przypisane do dokładnej ścieżki folderu. Po przeniesieniu folderu albo zmianie litery dysku Claude zaczyna z czystą pamięcią. To, co ważne, i tak jest w plikach (`CLAUDE.md`, `tasks/`, `STAN.md`), dlatego na nich opieramy pracę.

**Obsidian w telefonie nie otworzy folderu z Dysku Google.** Podgląd notatek w telefonie: aplikacja Dysk Google. Pełna synchronizacja Obsidianu na telefon to osobny temat (Obsidian Sync albo git).

**Projekt z kodem na Dysku Google.** Tysiące drobnych plików, wolna synchronizacja, uszkodzone repozytoria. Kod trzymaj w `C:\dev` albo `~/dev`, kopię na GitHubie.

## Logowania

**Logowania wygasają bez ostrzeżenia.** Claude, łączniki Google, Codex, Grok, GitHub, rclone: każde po swoim czasie. Objaw: coś, co działało, nagle zwraca błąd dostępu. Pierwszy krok zawsze ten sam: tabela „Logowania, które wygasają” w notatce „Mój zestaw AI”.

**`grok models` kłamie.** Potrafi pisać „nie jesteś zalogowany”, gdy `grok -p "OK"` działa. Sprawdzaj prawdziwym pytaniem.

**Grok kończy po jednym zdaniu (`cancelled`).** W trybie jednego pytania model chciał użyć narzędzia, a nikt nie mógł wyrazić zgody. Dodaj `--disable-web-search` i ogranicz liczbę tur.

**Codex odrzuca nazwę modelu.** Stara wersja programu nie zna nowych modeli. Zaktualizuj: `winget upgrade --id OpenAI.Codex`.

**rclone na wspólnym identyfikatorze bywa wolny.** Domyślnie rclone używa identyfikatora dzielonego z innymi użytkownikami. Przy częstym użyciu warto założyć własny w Google Cloud (rclone.org/drive, sekcja „Making your own client_id”).

## Praca z Claude

**Rozmowa otwarta w złym folderze.** Claude nie widzi `CLAUDE.md`, nie pamięta ustaleń. Zawsze otwieraj Claude w folderze pracy albo w folderze projektu.

**Hasło wklejone do rozmowy.** Zdarza się każdemu. Nie kasuj rozmowy w panice: zmień hasło w usłudze i zapisz nowe w Bitwardenie.

**„Gotowe” bez sprawdzenia.** Jeśli Claude mówi „gotowe” i nie pokazuje, jak sprawdził, poproś: „pokaż dowód, że działa”. To zasada 4 z `CLAUDE.md`.

**Jedna długa rozmowa na wszystko.** Po kilku godzinach Claude gubi szczegóły z początku. Jedna rozmowa na jedno zadanie; na koniec `/handoff`.

**Dane klientów w narzędziach AI.** Łącznik Gmail i drugie opinie wysyłają treści do zewnętrznych usług. Przed pracą na danych osobowych klientów sprawdź swoje obowiązki (RODO, umowy powierzenia) i warunki planu, z którego korzystasz.
