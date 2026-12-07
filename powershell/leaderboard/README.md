# Leaderboard

## Ziel

Erkennen, wo Vererbung schadet. `SelfDrivingCar` so umbauen, dass Komposition statt Vererbung trägt.

## Worum geht's

Eine Rennserie: `Race` vergibt Punkte für Platz 1 bis 3 (25, 18, 15), `Leaderboard` summiert und sortiert. Neben Fahrern starten selbstfahrende Autos. Sie heißen nach Firma und Algorithmus-Version.

## Start

- [src/Leaderboard.psm1](src/Leaderboard.psm1): `Driver`, `SelfDrivingCar`, `Race`, `Leaderboard`
- [tests/TestData.ps1](tests/TestData.ps1)
- [tests/Leaderboard.Tests.ps1](tests/Leaderboard.Tests.ps1)
- [tests/Race.Tests.ps1](tests/Race.Tests.ps1)

```powershell
cd powershell
.\run-tests.ps1 leaderboard
```

## Aufgabe

1. Lest `SelfDrivingCar` und den Konstruktor von `Race`. Benennt die Smells.
2. `sampleLeaderboard2` (mit selbstfahrendem Auto) wird nie geprüft. Schreibt zuerst Tests dafür.
3. Fragt: Wer sollte wissen, wie ein Teilnehmer heißt? Verschiebt dieses Wissen in kleinen Schritten.
4. Ersetzt die Vererbung durch Komposition. Nach jedem Schritt Tests grün, Commit.

## Worauf achten

- `-is [SelfDrivingCar]` in `Race`: Typ-Prüfungen sind ein Signal. Wofür?
- Was gibt `SelfDrivingCar` als Namen an `Driver` weiter? Erbt es etwas, das es nicht will (Refused Bequest)?
- `setAlgorithmVersion()` ändert ein Feld. Was passiert mit Gleichheit und Hash-Wert, wenn ein Rennen das Auto schon kennt?
- Die Testdaten sind statisch und werden geteilt. Ändert ein Test sie, leiden andere.

## Für Schnelle

- Der Test-Kommentar spricht von einem Bug bei Punktgleichstand. Gibt es ihn? Was legt die Reihenfolge fest?
- Ein dritter Teilnehmertyp kommt dazu. Wie viele Klassen müsst ihr anfassen?

---

Herkunft und Lizenz: [../NOTICE.md](../NOTICE.md), [LICENSE.txt](LICENSE.txt).
