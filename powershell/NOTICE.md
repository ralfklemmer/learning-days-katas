## telemetry-system, leaderboard, hero-quest, person

PowerShell-Ports der Java-Originale. Struktur, Smells und Testluecken sind absichtlich unveraendert uebernommen. Lizenztext liegt jeweils als `LICENSE.txt` im Kata-Ordner.

| Kata | Quelle | Copyright | Lizenz |
|---|---|---|---|
| telemetry-system | [Racing-Car-Katas](https://github.com/emilybache/Racing-Car-Katas), `Java/TelemetrySystem` | (c) 2015 Emily Bache | MIT |
| leaderboard | [Racing-Car-Katas](https://github.com/emilybache/Racing-Car-Katas), `Java/Leaderboard` | (c) 2015 Emily Bache | MIT |
| hero-quest | Hero Quest Refactoring Kata, Variante mit Data Class `QuestData` | (c) 2023 Peter Kofler | BSD (3-Klausel) |
| person | Person Refactoring Kata (Samman Coaching), Stand Initial-Commit | (c) 2018 Emily Bache | MIT |

## tennis, tire-pressure, turn-ticket-dispenser, text-converter

PowerShell-Ports der Java-Originale. Struktur, Smells und Testluecken sind absichtlich unveraendert uebernommen. Lizenztext liegt jeweils als `LICENSE.txt` im Kata-Ordner.

| Kata | Quelle | Copyright | Lizenz |
|---|---|---|---|
| tennis | [Tennis-Refactoring-Kata](https://github.com/emilybache/Tennis-Refactoring-Kata), `java`, nur `TennisGame1` bis `TennisGame3` | (c) Emily Bache | MIT |
| tire-pressure | [Racing-Car-Katas](https://github.com/emilybache/Racing-Car-Katas), `Java/TirePressureMonitoringSystem` | (c) 2015 Emily Bache | MIT |
| turn-ticket-dispenser | [Racing-Car-Katas](https://github.com/emilybache/Racing-Car-Katas), `Java/TurnTicketDispenser` | (c) 2015 Emily Bache | MIT |
| text-converter | [Racing-Car-Katas](https://github.com/emilybache/Racing-Car-Katas), `Java/TextConverter` | (c) 2015 Emily Bache | MIT |

Absichtlich rote Platzhaltertests aus den Originalen (Tag `IntentionallyRed`, von `run-tests.ps1` als "absichtlich rot" gemeldet): `turn-ticket-dispenser` (erwartet -1), `text-converter` (beide Tests erwarten "fixme"; `HtmlPagesConverter` scheitert schon an der fehlenden Datei `foo`).

## Werkzeuge

| Werkzeug | Ort | Copyright | Lizenz |
|---|---|---|---|
| Pester 5.9.1 | `tools/Pester` (unveraendert) | (c) Pester Team | Apache 2.0 |
