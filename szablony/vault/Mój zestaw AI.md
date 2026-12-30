---
title: "Mój zestaw AI"
created: {{DATA}}
updated: {{DATA}}
tags:
  - zestaw
---

# 🧰 Mój zestaw AI

> [!info]
> Co mam zainstalowane, jak tego używać i co robić, gdy przestanie działać. **Żadnych haseł w tym pliku**, tylko wskazania, gdzie leżą (Bitwarden).

## Co mam

| Narzędzie | Do czego | Jak uruchomić | Stan |
|---|---|---|---|
| Claude | główny asystent: planuje, pisze, wykonuje | aplikacja Claude, zakładka Code, folder: `{{VAULT}}` | {{STAN_CLAUDE}} |
| Obsidian | przeglądanie i pisanie notatek | otwórz vault `{{VAULT}}` | {{STAN_OBSIDIAN}} |
| Dysk Google | kopia notatek i dostęp z innych urządzeń | działa w tle | {{STAN_DYSK}} |
| Łączniki Gmail / Kalendarz / Dysk | Claude czyta pocztę, kalendarz i pliki | w Claude: „+” → Łączniki | {{STAN_LACZNIKI}} |
| rclone | Claude czyta Dokumenty i Arkusze Google | `rclone lsf gdrive:` | {{STAN_RCLONE}} |
| Dyktowanie: LocalVoice BudujemyAI (na Macu Handy) | dyktowanie zamiast pisania | przytrzymaj `{{SKROT_DYKTOWANIA}}` i mów | {{STAN_DYKTOWANIA}} |
| GitHub | kopia i historia projektów | `gh auth status` | {{STAN_GITHUB}} |
| Codex | druga opinia od modelu OpenAI | w Claude: `/druga-opinia` | {{STAN_CODEX}} |
| Grok | druga opinia od modelu xAI | w Claude: `/druga-opinia` | {{STAN_GROK}} |
| Bitwarden | wszystkie hasła i kody | rozszerzenie w przeglądarce, aplikacja w telefonie | {{STAN_BITWARDEN}} |

## Gdzie co leży

- Notatki i plany: `{{VAULT}}` (na Dysku Google)
- Projekty z kodem: `{{DEV}}` (poza Dyskiem; kopia na GitHubie)
- Hasła: w menedżerze haseł (Bitwarden, region EU). Hasło główne: na kartce w domu

## Logowania, które wygasają

Gdy coś nagle przestaje działać, najczęściej wygasło logowanie. Sprawdź i zaloguj ponownie:

| Co | Jak sprawdzić | Jak zalogować ponownie |
|---|---|---|
| Claude | aplikacja prosi o logowanie | zaloguj w oknie aplikacji |
| Łączniki Google | Claude pisze, że nie ma dostępu do poczty | „+” → Łączniki → połącz ponownie |
| GitHub | `gh auth status` | `gh auth login --web` |
| Codex | `codex login status` | `codex login` |
| Grok | `grok -p "OK"` (nie `grok models`) | `grok login` |
| rclone | `rclone lsf gdrive: --max-depth 1` | `rclone config reconnect gdrive:` |

## Moje nawyki pracy

1. **Dyktuję polecenie** w czterech częściach: kontekst → zadanie → format wyniku → po czym poznam, że gotowe.
2. **Najpierw plan**: przy większym zadaniu Claude zapisuje plan w [[tasks/todo|todo]] i czeka na moje „tak”.
3. **Sprawdzenie przed „gotowe”**: proszę o dowód, że działa.
4. **Poprawiam raz**: po mojej korekcie Claude zapisuje regułę w [[tasks/lessons|lessons]].
5. **Ważne decyzje**: proszę o `/druga-opinia`.
6. **Koniec dłuższej pracy**: `/handoff`, żeby następna rozmowa zaczęła od tego samego miejsca.
7. **Jeden komputer naraz** w tym folderze: zamykam Obsidian na jednym, zanim otworzę na drugim.
