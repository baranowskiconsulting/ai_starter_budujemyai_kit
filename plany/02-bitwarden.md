# Etap 2 — Bitwarden: sejf na hasła

**Cel:** zanim osoba założy kolejne konta (GitHub, ChatGPT, X), ma jedno bezpieczne miejsce na hasła i kody. Od tej chwili każde nowe hasło trafia do sejfu, a nie do notatek czy rozmowy z Claude.

**Ile to trwa:** ok. 20 minut. Prawie wszystko robi osoba; Claude prowadzi i czeka.

**Co się zmieni:** konto w Bitwardenie, rozszerzenie w przeglądarce, aplikacja w telefonie. Program na komputer jest opcjonalny.

**Źródło:** bitwarden.com (producent). Podstawowy plan jest bezpłatny. Premium (ok. 20 USD rocznie, sprawdź aktualną cenę) dodaje m.in. kody logowania dwuetapowego obok haseł.

## Zanim zaczniesz

Zapytaj, czy osoba ma już menedżer haseł (odpowiedź z rozpoznania).

- Ma i jest zadowolona (1Password, Bitwarden, inny) → nie zmieniaj. Przejdź od razu do sekcji „Zasady” i „Sprawdzenie”.
- Zapisuje hasła w przeglądarce, w notatkach albo używa jednego hasła wszędzie → ten etap jest dla niej.

Claude nie widzi sejfu i nie powinien. Nie proś o pokazanie haseł ani zrzutów ekranu z sejfu.

## Kroki (robi osoba, Claude tłumaczy po jednym)

### 1. Konto

1. Przeglądarka → sklep z rozszerzeniami → **Bitwarden Password Manager** → Dodaj.
2. Ikona tarczy → **Utwórz konto**.
3. **Region: bitwarden.eu** (na ekranie logowania lista „Logowanie na:” / „Logging in on:”). Serwery w Unii Europejskiej. Regionu nie da się później zmienić bez zakładania nowego konta, więc wybierz od razu.

### 2. Hasło główne

- 4–5 losowych słów z myślnikami i liczbą. Własnych, nie z przykładu.
- Zapisane **długopisem na kartce**, schowane w domu. Nie w telefonie, nie w pliku, nie w rozmowie z Claude.
- Nie da się go odzyskać. Kto je zapomni, traci sejf.
- Nieużywane nigdzie indziej.

### 3. Logowanie dwuetapowe do Bitwardena

1. vault.bitwarden.eu → Ustawienia → Bezpieczeństwo → Logowanie dwuetapowe.
2. Najprościej: aplikacja z kodami w telefonie.
3. **Kod odzyskiwania** dopisz na tę samą kartkę co hasło główne.

### 4. Telefon

- iPhone: App Store → Bitwarden → logowanie z regionem EU → Ustawienia → Hasła → Autouzupełnianie → Bitwarden; w aplikacji włącz Face ID.
- Android: Sklep Play → Bitwarden → logowanie z regionem EU → zgoda na autouzupełnianie; odblokowanie odciskiem.

### 5. Pierwsze wpisy

Osoba dodaje do sejfu konta, których zestaw już dotyka: **Google** i **Claude**. Przy okazji warto włączyć logowanie dwuetapowe na koncie Google.

### 6. Program na komputer (opcjonalnie)

Rozszerzenie w przeglądarce wystarcza. Jeśli osoba chce osobny program: Windows `winget install --id Bitwarden.Bitwarden -e --source winget`, macOS `brew install --cask bitwarden` (tryby instalacji: `SKILL.md`).

## Zasady (powiedz je osobie i sprawdź, że są w jej CLAUDE.md)

1. Hasło główne tylko na kartce.
2. Hasła i klucze nie trafiają do rozmowy z AI ani do notatek. W notatkach piszemy tylko, gdzie leżą: „Bitwarden: wpis Hosting”.
3. Hasło, które trafiło do rozmowy, zmieniamy od razu.
4. Każde nowe hasło z generatora Bitwardena, każde inne.

Ściąga dla osoby leży w jej folderze pracy: `Bitwarden – ściąga.md`.

## Sprawdzenie

Zapytaj osobę o trzy rzeczy (odpowiada tak/nie, niczego nie pokazuje):

1. Czy hasło główne i kod odzyskiwania są zapisane na kartce?
2. Czy logowanie dwuetapowe do Bitwardena jest włączone?
3. Czy w sejfie są wpisy Google i Claude?

## Gdy coś nie działa

- Na ekranie logowania nie widać wyboru regionu → jest pod polem adresu e-mail jako mała lista rozwijana; w aplikacjach mobilnych na pierwszym ekranie.
- Osoba założyła już konto w regionie US → działa tak samo; przenosiny wymagają nowego konta i eksportu, więc zostaw, chyba że sama chce.

## Jak cofnąć

Konto usuwa się w vault.bitwarden.eu → Ustawienia → Moje konto → Usuń konto. Rozszerzenie i aplikację odinstalowuje się jak każdą inną.

## Co zapisać w postępie

„Bitwarden: zrobione RRRR-MM-DD, region EU” albo „ma własny menedżer: <nazwa>”. Nic więcej.
