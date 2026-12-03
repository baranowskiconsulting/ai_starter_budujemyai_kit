---
title: "Bitwarden – ściąga"
created: {{DATA}}
tags:
  - bezpieczenstwo
---

# 🔐 Bitwarden — ściąga

> [!abstract]
> Menedżer haseł do pracy z każdego urządzenia. Serwer widzi tylko zaszyfrowany sejf. Otwiera go wyłącznie Twoje hasło główne, na Twoim urządzeniu.

## Założenie konta

1. Przeglądarka → sklep z rozszerzeniami → **Bitwarden Password Manager** → Dodaj
2. Ikona tarczy na pasku → **Utwórz konto**
   - Region: **bitwarden.eu** (serwery w Unii Europejskiej). W aplikacji na telefonie przy logowaniu też wskaż region **EU**
3. **Hasło główne**: 4–5 losowych słów (np. `tramwaj-ogorek-lampa-zenit-42`, ale wymyśl własne)
   - ✍️ zapisz długopisem na kartce i schowaj w domu (nie w telefonie, nie w pliku)
   - ❗ nie da się go odzyskać; nie używaj go nigdzie indziej

## Telefon

| Urządzenie | Kroki |
|---|---|
| iPhone | App Store → Bitwarden → zaloguj (region EU) → Ustawienia iOS → Hasła → Autouzupełnianie → Bitwarden; w aplikacji włącz Face ID |
| Android | Sklep Play → Bitwarden → zaloguj (region EU) → zgoda na autouzupełnianie; odblokowanie odciskiem |

## Logowanie dwuetapowe do Bitwardena

1. Wejdź na **vault.bitwarden.eu** → Ustawienia → Bezpieczeństwo → **Logowanie dwuetapowe**
2. Najprościej: aplikacja z kodami (authenticator) w telefonie
3. ✍️ **Kod odzyskiwania** dopisz na tę samą kartkę co hasło główne

## Co włożyć do sejfu

- Loginy do wszystkiego, z czym pracuje Claude: **Google, Claude, GitHub, ChatGPT (Codex), X / Grok**
- Bank, hosting, domeny, poczta, social media
- Bezpieczne notatki: klucze API i kody odzyskiwania innych usług
- Przy każdej usłudze włącz logowanie dwuetapowe, jeśli się da

## Na co dzień

- Bitwarden **wypełnia formularze jednym kliknięciem**, gdy sejf jest odblokowany
- Odblokowanie raz na sesję: PIN na komputerze, twarz albo odcisk na telefonie
- Sejf działa też bez internetu (kopia w aplikacji)
- Nowe hasła twórz generatorem Bitwardena, każde inne

## Zasady

> [!warning]
> 1. Hasło główne tylko na kartce w domu, nigdy cyfrowo
> 2. Haseł i kluczy nie wklejam do czatu z AI ani do notatek. W notatkach piszę tylko, gdzie leżą („Bitwarden: wpis Hosting”)
> 3. Jeśli hasło trafiło do czatu: zmieniam je od razu
