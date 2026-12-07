# Hero Quest

## Ziel

Viele Smells auf engem Raum benennen und in kleinen Schritten auflösen. Aus einer Datensammlung echte Objekte machen.

## Worum geht's

Ein Held findet einen Gegenstand, benutzt ihn, repariert ihn und fällt von einer Klippe. Alle Werte von Held und Gegenstand stecken in einer Klasse `QuestData` mit Gettern und Settern. Die Logik liegt in statischen Methoden von `HeroQuest`.

## Start

- [src/main/java/codingdojo/HeroQuest.java](src/main/java/codingdojo/HeroQuest.java)
- [src/main/java/codingdojo/QuestData.java](src/main/java/codingdojo/QuestData.java)
- [src/main/java/codingdojo/Main.java](src/main/java/codingdojo/Main.java): zeigt einen Ablauf auf der Konsole
- [src/test/java/codingdojo/HeroQuestTest.java](src/test/java/codingdojo/HeroQuestTest.java)

```bash
cd java
./mvnw test -pl hero-quest        # Windows: mvnw.cmd test -pl hero-quest
```

## Aufgabe

1. Sammelt Smells in `HeroQuest` und `QuestData`. Benennt sie (Fowler). Noch nichts ändern.
2. Welche Felder in `QuestData` gehören zusammen? Welche Methode arbeitet mit welchen Feldern?
3. Räumt in kleinen Moves auf: Rename, Extract Method, Inline, Move Method. Tests grün, Commit.
4. Ersetzt die `if`-Kette in `itemApplyEffectToPlayer` durch Enum, Map/Lambda oder Polymorphie.
5. Diskutiert: Ist `QuestData` ein Objekt oder eine Datenstruktur? Was soll es am Ende sein?

## Worauf achten

- Parameterlisten wie bei `playerToString(...)`: Welche Werte reisen immer gemeinsam (Data Clumps)?
- `itemKind` als String mit `"Junk"`, `"Health"`, `"Strength"`, `"Magic"`: Primitive Obsession?
- Zahlen wie `-5`, `* 2 + 1`, `/ 2`, `< 5`: Was bedeuten sie fachlich?
- `System.out.println` mitten in der Logik: Was davon prüfen die Tests? Ausgabe oder Rückgabe?
- Die Tests rufen die statischen Methoden direkt auf. Ändert ihr eine Signatur, ändert Tests im selben kleinen Schritt mit.

## Für Schnelle

- Wie würde `Main` aussehen, wenn Held und Gegenstand eigene Objekte wären?
- Welche Regeln (z. B. Gegenstand wird zu Schrott) gehören in welches Objekt?

---

Herkunft und Lizenz: [NOTICE.md](NOTICE.md), [LICENSE.txt](LICENSE.txt).
