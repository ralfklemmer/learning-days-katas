# Telemetry System

## Ziel

Ein Fremdsystem (Modem) hinter eine Grenze legen. `checkTransmission()` ohne echte Verbindung testen.

## Worum geht's

`TelemetryDiagnosticControls.checkTransmission()` trennt die Verbindung, wählt sich bis zu dreimal neu ein, schickt eine Diagnose-Nachricht und speichert die Antwort in `diagnosticInfo`. Der `TelemetryClient` simuliert ein Modem mit Zufall.

## Start

- [src/TelemetrySystem.psm1](src/TelemetrySystem.psm1): `TelemetryDiagnosticControls` und `TelemetryClient` (simuliert, nicht ändern)
- [tests/TelemetryDiagnosticControls.Tests.ps1](tests/TelemetryDiagnosticControls.Tests.ps1): leer

```powershell
cd powershell
.\run-tests.ps1 telemetry-system
```

## Aufgabe

1. Der Test ist leer, aber grün. Was soll er laut Namen prüfen? Was hindert euch daran?
2. Benennt alle Abhängigkeiten von `TelemetryDiagnosticControls`.
3. Macht den Client von außen austauschbar. Kleinster Schritt zuerst, Tests grün, Commit.
4. Tests: Diagnose-Nachricht wird gesendet, Antwort landet in `diagnosticInfo`; nach drei Fehlversuchen kommt eine Exception.
5. Prüft, was `TelemetryDiagnosticControls` vom Client wirklich braucht.

## Worauf achten

- `$this.telemetryClient = [TelemetryClient]::new()`: Der Konstruktor entscheidet über das Fremdsystem.
- Der Zufall hat einen festen Seed. Tests, die darauf bauen, sind trotzdem zerbrechlich. Warum?
- `checkTransmission()` liefert nichts, sondern schreibt ein Feld. Wäre eine Rückgabe klarer (CQS)?
- Wozu ist `setDiagnosticInfo()` öffentlich?
- `TelemetryClient` kann verbinden, senden, empfangen. Braucht jeder Nutzer alles?

## Für Schnelle

- Schreibt einen eigenen Fake ohne Framework. Wann wäre ein Mock-Framework besser?
- Wo genau verläuft die Grenze zwischen eurem Code und dem Modem?

---

Herkunft und Lizenz: [../NOTICE.md](../NOTICE.md), [LICENSE.txt](LICENSE.txt).
