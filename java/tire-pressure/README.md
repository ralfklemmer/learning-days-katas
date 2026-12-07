# Tire Pressure

## Ziel

Erkennen, warum `Alarm` schwer testbar ist. Die Abhängigkeit zum Sensor lösen und `Alarm` mit echten Unit-Tests absichern.

## Worum geht's

Ein Reifendruck-Alarm. `check()` liest einen Wert vom `Sensor` und schaltet den Alarm ein, wenn der Druck außerhalb von 17 bis 21 psi liegt. `isAlarmOn()` meldet den Zustand. Der `Sensor` liefert Zufallswerte.

## Start

- [src/main/java/tddmicroexercises/tirepressuremonitoringsystem/Alarm.java](src/main/java/tddmicroexercises/tirepressuremonitoringsystem/Alarm.java)
- [src/main/java/tddmicroexercises/tirepressuremonitoringsystem/Sensor.java](src/main/java/tddmicroexercises/tirepressuremonitoringsystem/Sensor.java): simulierter Sensor, nicht ändern
- [src/test/java/tddmicroexercises/tirepressuremonitoringsystem/AlarmTest.java](src/test/java/tddmicroexercises/tirepressuremonitoringsystem/AlarmTest.java)

```bash
cd java
./mvnw test -pl tire-pressure        # Windows: mvnw.cmd test -pl tire-pressure
```

## Aufgabe

1. Versucht einen Test: Druck zu niedrig, Alarm an. Woran scheitert ihr? Benennt die Ursache.
2. Prüft `check()` und `isAlarmOn()` gegen CQS: Wer ändert Zustand, wer liefert nur?
3. Macht den Sensor von außen austauschbar (Dependency Injection). Kleinster Schritt zuerst, Tests grün, Commit.
4. Schreibt Tests: zu niedrig, zu hoch, im Bereich, genau auf den Grenzen.
5. Benennt den alten Test `foo` so, dass er sagt, was er prüft.

## Worauf achten

- `protected Sensor sensor = new Sensor();`: Wer entscheidet, welcher Sensor benutzt wird?
- Bestehende Aufrufer erzeugen `Alarm` ohne Argumente. Sollen sie weiter funktionieren?
- Grenzen: `<` oder `<=`? Was gilt bei genau 17 und 21? Erst Test, dann ändern.
- Geht der Alarm wieder aus, wenn der Druck normal wird? Ist das gewollt? Erst fragen, dann ändern.
- Ein Interface ist der saubere Schnitt. Was ist der kleinste Typ, den `Alarm` wirklich braucht?

## Für Schnelle

- Ist "psi" ein Begriff des Alarms oder ein Detail des Sensors? Was ändert sich, wenn ein Sensor bar liefert?
- Wo würdet ihr die Schwellwerte hinlegen, wenn sie pro Fahrzeug verschieden sind?

---

Herkunft und Lizenz: [NOTICE.md](NOTICE.md), [LICENSE.txt](LICENSE.txt).
