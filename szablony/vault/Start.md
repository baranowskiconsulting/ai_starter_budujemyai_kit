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
| 🔐 Hasła | [[Bitwarden – ściąga]] | Jak trzymam hasła i klucze |
| 🧰 Mój zestaw | [[Mój zestaw AI]] | Co mam zainstalowane i jak tego używać |

## Zasady pracy

Zasady współpracy z Claude opisane są w [[CLAUDE]] — plan przed działaniem, weryfikacja przed „gotowe”, lekcje po każdej korekcie.

## Jak pracuję z Claude

```mermaid
graph LR
    A[💡 Pomysł lub zadanie] --> B[🎙️ Dyktuję polecenie]
    B --> C[📝 Claude pisze plan]
    C --> D[✅ Zatwierdzam]
    D --> E[⚙️ Claude wykonuje i sprawdza]
    E --> F[📚 Lekcje i notatki]
    F --> A
```
