# Turn Ticket Dispenser

## Ziel

Versteckten globalen Zustand erkennen. Die Nummernfolge austauschbar machen und das Verhalten mit Unit-Tests absichern.

## Worum geht's

Ein Automat gibt Wartenummern aus, wie an einer Theke. `getTurnTicket()` liefert ein `TurnTicket` mit der nächsten Nummer. Alle Automaten im selben Laden müssen eindeutige Nummern ausgeben.

## Start

- [src/main/java/tddmicroexercises/turnticketdispenser/TicketDispenser.java](src/main/java/tddmicroexercises/turnticketdispenser/TicketDispenser.java)
- [src/main/java/tddmicroexercises/turnticketdispenser/TurnNumberSequence.java](src/main/java/tddmicroexercises/turnticketdispenser/TurnNumberSequence.java)
- [src/main/java/tddmicroexercises/turnticketdispenser/TurnTicket.java](src/main/java/tddmicroexercises/turnticketdispenser/TurnTicket.java)
- [src/test/java/tddmicroexercises/turnticketdispenser/TicketDispenserTest.java](src/test/java/tddmicroexercises/turnticketdispenser/TicketDispenserTest.java): absichtlich rot

```bash
cd java
./mvnw test -pl turn-ticket-dispenser        # Windows: mvnw.cmd test -pl turn-ticket-dispenser
```

## Aufgabe

1. Lest den roten Platzhalter-Test. Was prüft er, was sollte er prüfen?
2. Schreibt zwei Tests, die je ein Ticket ziehen. Laufen sie einzeln und zusammen gleich? Benennt die Ursache.
3. Macht die Nummernfolge für `TicketDispenser` von außen austauschbar. Bestehende Aufrufer bleiben heil.
4. Tests: aufeinanderfolgende Nummern, zwei Automaten mit gemeinsamer Folge.
5. Ersetzt den Platzhalter durch eure Tests.

## Worauf achten

- `static` in `TurnNumberSequence`: Wer kann den Zähler sehen und ändern?
- `getNextTurnNumber()` liefert und ändert zugleich. Verstößt das gegen CQS? Ist es hier trotzdem sinnvoll?
- Was ist das fachliche Versprechen: eindeutige Nummern pro Laden. Testet das, nicht die Implementierung.
- Ein Test darf nicht davon abhängen, welcher Test vorher lief.

## Für Schnelle

- Ist `TurnTicket` ein Value Object? Was fehlt dafür?
- Was passiert, wenn zwei Automaten gleichzeitig ziehen?

---

Herkunft und Lizenz: [NOTICE.md](NOTICE.md), [LICENSE.txt](LICENSE.txt).
