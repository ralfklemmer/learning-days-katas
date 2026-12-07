# Person

## Ziel

Primitive Obsession erkennen. Value Objects einführen: klein, unveränderlich, mit eigenen Regeln (DDD light).

## Worum geht's

Eine `Person` hat eine Rolle (als Zahl), eine schwedische Personennummer und eine Telefonnummer, alles als Strings oder `int`. Daraus berechnet sie `birthYear()`, `countryCode()` und `canDeleteUsers()`.

## Start

- [src/main/java/sammancoaching/Person.java](src/main/java/sammancoaching/Person.java)
- [src/test/java/sammancoaching/PersonTest.java](src/test/java/sammancoaching/PersonTest.java)

```bash
cd java
./mvnw test -pl person        # Windows: mvnw.cmd test -pl person
```

## Aufgabe

1. Benennt, welche fachlichen Begriffe hier nur als `int` oder String existieren.
2. Sucht die Regeln: Prüfung, Umformung, Berechnung. Zu welchem Begriff gehört jede Regel?
3. Führt ein erstes Value Object ein. Kleine Schritte, Tests grün, Commit.
4. Macht es unveränderlich. Was passiert mit den Settern?
5. Wiederholt das für den nächsten Begriff.

## Worauf achten

- Die Telefonnummer wird im Konstruktor nicht geprüft, die Personennummer schon. Absicht oder Zufall?
- Getter und Setter für alles: Objekt mit Verhalten oder Datenstruktur?
- Ein Value Object ist gleich, wenn seine Werte gleich sind. Testet das.

## Für Schnelle

- Ist `Person` selbst ein Value Object oder eine Entity? Woran erkennt ihr das?
- Wie würde `canDeleteUsers()` aussehen, wenn die Rolle ein eigenes Objekt wäre?

---

Herkunft und Lizenz: [NOTICE.md](NOTICE.md), [LICENSE.txt](LICENSE.txt).
