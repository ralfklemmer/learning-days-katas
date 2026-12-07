# Telemetry System

## Ziel

Ein Fremdsystem (Modem) hinter eine Grenze legen. `checkTransmission()` ohne echte Verbindung testen.

## Worum geht's

`TelemetryDiagnosticControls.checkTransmission()` trennt die Verbindung, wählt sich bis zu dreimal neu ein, schickt eine Diagnose-Nachricht und speichert die Antwort in `diagnosticInfo`. Der `TelemetryClient` simuliert ein Modem mit Zufall.

## Start

- [src/main/java/tddmicroexercises/telemetrysystem/TelemetryDiagnosticControls.java](src/main/java/tddmicroexercises/telemetrysystem/TelemetryDiagnosticControls.java)
- [src/main/java/tddmicroexercises/telemetrysystem/TelemetryClient.java](src/main/java/tddmicroexercises/telemetrysystem/TelemetryClient.java): simuliertes Modem, nicht ändern
- [src/test/java/tddmicroexercises/telemetrysystem/TelemetryDiagnosticControlsTest.java](src/test/java/tddmicroexercises/telemetrysystem/TelemetryDiagnosticControlsTest.java): leer

```bash
cd java
./mvnw test -pl telemetry-system        # Windows: mvnw.cmd test -pl telemetry-system
```

## Aufgabe

1. Der Test ist leer, aber grün. Was soll er laut Namen prüfen? Was hindert euch daran?
2. Benennt alle Abhängigkeiten von `TelemetryDiagnosticControls`.
3. Macht den Client von außen austauschbar. Kleinster Schritt zuerst, Tests grün, Commit.
4. Tests: Diagnose-Nachricht wird gesendet, Antwort landet in `diagnosticInfo`; nach drei Fehlversuchen kommt eine Exception.
5. Prüft, was `TelemetryDiagnosticControls` vom Client wirklich braucht.

## Worauf achten

- `telemetryClient = new TelemetryClient();`: Der Konstruktor entscheidet über das Fremdsystem.
- Der Zufall hat einen festen Seed. Tests, die darauf bauen, sind trotzdem zerbrechlich. Warum?
- `checkTransmission()` liefert nichts, sondern schreibt ein Feld. Wäre eine Rückgabe klarer (CQS)?
- Wozu ist `setDiagnosticInfo()` öffentlich?
- `TelemetryClient` kann verbinden, senden, empfangen. Braucht jeder Nutzer alles?

## Für Schnelle

- Schreibt einen eigenen Fake ohne Framework. Wann wäre ein Mock-Framework besser?
- Wo genau verläuft die Grenze zwischen eurem Code und dem Modem?

---

Herkunft und Lizenz: [NOTICE.md](NOTICE.md), [LICENSE.txt](LICENSE.txt).
