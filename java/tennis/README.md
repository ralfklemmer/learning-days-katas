# Tennis

## Ziel

Smells finden und benennen. Komplexität messen. Danach `TennisGame1` in kleinen, sicheren Schritten aufräumen.

## Worum geht's

Drei Klassen zählen ein Tennis-Game: Love, Fifteen, Thirty, Forty, Deuce, Advantage, Win. `wonPoint(playerName)` vergibt einen Punkt, `getScore()` liefert den Spielstand als Text. Alle drei Klassen machen fachlich dasselbe, nur unterschiedlich schlecht.

## Start

- [src/main/java/TennisGame1.java](src/main/java/TennisGame1.java): Kern-Kata
- [src/main/java/TennisGame2.java](src/main/java/TennisGame2.java): Beweis-Kata
- [src/main/java/TennisGame3.java](src/main/java/TennisGame3.java): Beweis-Kata
- [src/test/java/TennisTest.java](src/test/java/TennisTest.java): prüft alle drei Klassen mit denselben Spielständen

```bash
cd java
./mvnw test -pl tennis        # Windows: mvnw.cmd test -pl tennis
```

## Aufgabe

1. Lest `TennisGame1.getScore()`. Sammelt Smells und benennt sie (Fowler). Noch nichts ändern.
2. Zählt die Pfade (zyklomatische Komplexität) von `getScore()` in `TennisGame1` und `TennisGame3`. Was ist leichter zu lesen? Ist kürzer immer besser?
3. Räumt `TennisGame1` auf: nur Rename, Extract Method, Inline. Nach jedem Schritt Tests grün, dann Commit.
4. Sucht die `switch`- und `if`-Ketten. Welche lassen sich durch Enum, Map/Lambda oder Polymorphie ersetzen? Probiert eine Variante.
5. Beweis-Kata: dasselbe Vorgehen allein an `TennisGame2` oder `TennisGame3`.

## Worauf achten

- Namen: `m_score1`, `tempScore`, `minusResult`, `p1N`, `s`. Was sagt ein Name über die Absicht?
- Die Spielernamen kommen in den Konstruktor. Wo werden sie wirklich benutzt, wo stehen `"player1"`/`"player2"` fest im Code?
- `TennisGame2`: Welche Methoden und Felder braucht niemand? Was ist öffentlich, ohne Grund?
- Gleiche Zahl-zu-Wort-Zuordnung an mehreren Stellen: Duplicated Code oder Zufall?
- Ein Schritt = eine benannte Refactoring-Bewegung. Wird es rot: zurück zum letzten Commit, kleiner wiederholen.

## Für Schnelle

- Neue Regel: Ein Game braucht drei statt zwei Punkte Vorsprung. Wie viele Stellen müsst ihr in jeder Version ändern?
- Welche der drei Versionen würdet ihr in einem halben Jahr am liebsten ändern? Warum?

---

Herkunft und Lizenz: [NOTICE.md](NOTICE.md), [LICENSE.txt](LICENSE.txt).
