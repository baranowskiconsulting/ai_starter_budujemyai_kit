# Polityka bezpieczeństwa — AI Starter BudujemyAI Kit

*English summary below.*

## Wspierane wersje

Poprawki bezpieczeństwa trafiają do najnowszej wersji z gałęzi `main`. Starszych wersji nie łatam osobno. Aktualizacja: w folderze `~/.claude/skills/starter-kit/` zrób `git fetch`, przejrzyj zmiany (`git log HEAD..origin/main --oneline`) i dopiero potem `git pull`.

| Wersja | Wsparcie |
|---|---|
| 0.2.x (gałąź `main`) | tak |
| starsze | nie |

## Jak zgłosić lukę

**Nie zgłaszaj luk publicznie w Issues** — zanim pojawi się poprawka, każdy mógłby ją wykorzystać.

1. **Preferowane:** prywatne zgłoszenie na GitHubie — zakładka **Security** → **Report a vulnerability** w tym repozytorium. Zgłoszenie widzisz tylko Ty i autor.
2. **Albo e-mail:** ai@baranowski.consulting, w temacie „AI Starter Kit — bezpieczeństwo”.

W zgłoszeniu napisz:
- czego dotyczy luka i jaki może mieć skutek,
- jak ją odtworzyć (plik i krok planu, system, wersja zestawu albo numer commitu),
- czy luka jest już gdzieś opisana publicznie.

Nie dołączaj swoich haseł, kluczy API ani zawartości sejfu z hasłami.

## Co dalej

- Potwierdzę otrzymanie zgłoszenia zwykle w ciągu 14 dni.
- Po potwierdzeniu luki przygotuję poprawkę i opiszę ją w historii zmian repozytorium. Jeśli chcesz, podziękuję Ci w opisie poprawki.
- Proszę, nie publikuj szczegółów, dopóki poprawka nie trafi do gałęzi `main`.

## Co szczególnie interesuje

Zestaw to instrukcje, według których Claude instaluje programy i ustawia warsztat na Twoim komputerze, więc najważniejsze są zgłoszenia, w których:
- instrukcje prowadzą Claude do instalacji czegoś spoza listy w `docs/co-instalujemy.md` albo z innego źródła niż tam podane,
- w plikach zestawu da się ukryć polecenia, które Claude wykona bez wiedzy użytkownika (prompt injection),
- jakiś krok osłabia uprawnienia albo ustawienia bezpieczeństwa Claude, pomija pytanie o zgodę albo ujawnia hasła i klucze (w rozmowie, notatkach, logach),
- skrypty w `narzedzia/` robią więcej, niż opisują.

Pytania o działanie zestawu i zwykłe błędy zgłaszaj w Issues.

---

## English summary

Security fixes go to the latest version on the `main` branch (0.2.x). Please **do not open public issues** for vulnerabilities. Report them privately via GitHub (**Security → Report a vulnerability**) or by e-mail to ai@baranowski.consulting (subject: "AI Starter Kit — security"). Include what is affected, steps to reproduce, your OS and the kit version or commit. Never include your passwords or API keys. I usually acknowledge reports within 14 days. Please don't publish details before a fix lands on `main`.
