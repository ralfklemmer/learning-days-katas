# Learning Days Katas

## Worum geht's

Kleine Code-Basen mit eingebauten Problemen. Ihr lernt, Code Smells zu erkennen, sie beim Namen zu nennen und Code in kleinen, sicheren Schritten zu verbessern. Jede Kata gibt es in Java und PowerShell, mit gleichem Ordnernamen.

## Regeln der Gruppenarbeit

- **Mob Programming** in Gruppen von 3 bis 4: eine Person tippt (Driver), die anderen denken und sagen an (Navigator). Der Driver tippt nur, was die Gruppe sagt.
- **Rotation**: Driver wechselt alle paar Minuten. Timer stellen.
- **Erst benennen, dann ändern**: Smell finden, Namen geben (Fowler), aufschreiben. Erst danach anfassen.
- **Kleine Schritte**: ein Schritt = eine benannte Refactoring-Bewegung (Rename, Extract Method, Inline …).
- **Tests nach jedem Schritt grün.** Rot? Zurück zum letzten Commit, kleiner wiederholen.
- **Micro-Commits**: nach jedem grünen Schritt committen. Nachricht = Name des Schritts, z. B. `Extract Method scoreName`.

Smell-Namen zum Nachschlagen (Fowler): Mysterious Name, Duplicated Code, Long Function, Long Parameter List, Global Data, Mutable Data, Divergent Change, Shotgun Surgery, Feature Envy, Data Clumps, Primitive Obsession, Repeated Switches, Loops, Lazy Element, Speculative Generality, Temporary Field, Message Chains, Middle Man, Insider Trading, Large Class, Data Class, Refused Bequest, Comments.

## Setup

### Java

- JDK 21. IDE: IntelliJ IDEA empfohlen, `java/pom.xml` als Projekt öffnen.
- Maven-Multi-Modul, JUnit 6 + AssertJ. Maven selbst ist nicht nötig, der Wrapper lädt es.

```bash
cd java
./mvnw test                  # alle Katas
./mvnw test -pl tennis       # eine Kata
```

Windows: `mvnw.cmd test` bzw. `mvnw.cmd test -pl tennis`.

### PowerShell

- Windows PowerShell 5.1 oder PowerShell 7. Editor: VS Code mit PowerShell-Extension empfohlen.
- Pester 5.9.1 liegt im Repo (`powershell/tools/`). Keine Installation nötig.

```powershell
cd powershell
.\run-tests.ps1              # alle Katas
.\run-tests.ps1 tennis       # eine Kata
```

Stolpersteine unter Windows:

- **ExecutionPolicy** blockiert Skripte: `powershell -ExecutionPolicy Bypass -File .\run-tests.ps1 tennis`
- **ZIP-Download** markiert Dateien als "aus dem Internet": einmal im Repo-Ordner `Get-ChildItem -Recurse | Unblock-File`
- **Klassen werden nicht neu geladen**: PowerShell lädt eine geänderte Klasse in einer laufenden Session nicht neu. `run-tests.ps1` startet jede Kata in einem frischen Prozess. Tests also immer darüber starten, nicht per F5 in einer alten Session.
- **Nur ASCII im Code**: Windows PowerShell 5.1 liest Dateien ohne BOM falsch. Keine Umlaute in `.ps1`/`.psm1`.

## Fahrplan

| Thema | Kern-Kata (gemeinsam) | Beweis-Kata (Gruppe) |
|---|---|---|
| Smells erkennen | tennis `TennisGame1` | tennis `TennisGame2`/`TennisGame3`, hero-quest |
| Zyklomatische Komplexität | tennis `TennisGame1` vs. `TennisGame3` | tennis `TennisGame2` |
| Chaos auseinanderziehen (Rename, Extract Method, Inline) | tennis `TennisGame1` | hero-quest |
| Conditionals ersetzen (Enum, Map/Lambda, Polymorphie) | tennis `TennisGame1` | hero-quest |
| Testbarkeit erkennen + Dependency Injection | tire-pressure | turn-ticket-dispenser, text-converter |
| Fremdsysteme entkoppeln / Boundaries | tire-pressure | telemetry-system, text-converter |
| CQS (Command Query Separation) | tire-pressure (`check()` vs. `isAlarmOn()`) | turn-ticket-dispenser |
| Komposition statt Vererbung | leaderboard | – |
| DDD light: Value Objects, immutable, Objekt vs. Datenstruktur | person | hero-quest (`QuestData`) |

Wer fertig ist, nimmt die nächste Beweis-Kata.

| Kata | Java | PowerShell |
|---|---|---|
| tennis | [java/tennis](java/tennis/README.md) | [powershell/tennis](powershell/tennis/README.md) |
| tire-pressure | [java/tire-pressure](java/tire-pressure/README.md) | [powershell/tire-pressure](powershell/tire-pressure/README.md) |
| turn-ticket-dispenser | [java/turn-ticket-dispenser](java/turn-ticket-dispenser/README.md) | [powershell/turn-ticket-dispenser](powershell/turn-ticket-dispenser/README.md) |
| text-converter | [java/text-converter](java/text-converter/README.md) | [powershell/text-converter](powershell/text-converter/README.md) |
| telemetry-system | [java/telemetry-system](java/telemetry-system/README.md) | [powershell/telemetry-system](powershell/telemetry-system/README.md) |
| leaderboard | [java/leaderboard](java/leaderboard/README.md) | [powershell/leaderboard](powershell/leaderboard/README.md) |
| hero-quest | [java/hero-quest](java/hero-quest/README.md) | [powershell/hero-quest](powershell/hero-quest/README.md) |
| person | [java/person](java/person/README.md) | [powershell/person](powershell/person/README.md) |

## Woran erkenne ich testbaren Code?

Warnzeichen, dass ein Test schwer wird:

1. `new` / `::new()` für Fremdsysteme mitten im Code (Datei, Netz, Datenbank, Hardware).
2. Statischer oder globaler Zustand, der zwischen Aufrufen und Tests weiterlebt.
3. Zufall, aktuelle Zeit, Dateien oder Netz werden direkt benutzt statt hereingegeben.
4. Methoden, die zugleich Zustand ändern und ein Ergebnis liefern (CQS verletzt).
5. Versteckte Abhängigkeiten: Die Signatur zeigt nicht, was die Methode braucht.
6. Konstruktoren, die arbeiten (lesen, verbinden, rechnen) statt nur Felder zu setzen.
7. Lange Methoden mit vielen Pfaden (hohe zyklomatische Komplexität).
8. Ausgabe auf die Konsole statt Rückgabe eines Werts.
9. Ergebnisse landen in Feldern statt im Rückgabewert.
10. Leere, rote oder nichtssagende Tests (`foo`): Niemand weiß, was gelten soll.

## Dependency Injection in PowerShell ohne Framework

Idee: Eine Klasse erzeugt ihre Abhängigkeit nicht selbst, sondern bekommt sie von außen. Im Test gebt ihr etwas Kontrollierbares hinein.

```powershell
class SystemClock {
    [datetime] Now() { return [datetime]::Now }
}

class Greeter {
    hidden $clock                       # ohne Typ: jedes Objekt mit Now() passt

    Greeter($clock) { $this.clock = $clock }

    [string] Greet() {
        if ($this.clock.Now().Hour -lt 12) { return 'Good morning' }
        return 'Hello'
    }
}

$greeter = [Greeter]::new([SystemClock]::new())    # Produktion
```

Im Test ein Fake mit derselben Methode:

```powershell
class FixedClock {
    hidden [datetime]$time
    FixedClock([datetime]$time) { $this.time = $time }
    [datetime] Now() { return $this.time }
}

[Greeter]::new([FixedClock]::new([datetime]::Today.AddHours(9))).Greet() | Should -Be 'Good morning'
```

- PowerShell kennt keine eigenen Interfaces. Es reicht ein Objekt mit passender Methode, oder eine Unterklasse (`class FixedClock : SystemClock`), wenn der Parameter typisiert sein soll.
- Bei Funktionen: Abhängigkeit als Parameter, z. B. `param([scriptblock]$Now = { Get-Date })`. Der Default hält bestehende Aufrufer am Laufen.
- Alte Aufrufer ohne Argument? Ein zweiter Konstruktor ohne Parameter setzt die echte Abhängigkeit.
- Pester-`Mock` ersetzt nur Commands (Funktionen, Cmdlets), keine Methoden von Klassen. Für Klassen also: Abhängigkeit hereingeben.

## Absichtlich rote Tests

Die Platzhalter-Tests in **turn-ticket-dispenser** und **text-converter** sind aus den Originalen übernommen und absichtlich rot. Sie sind euer Startpunkt: lesen, verstehen, durch echte Tests ersetzen.

- Java: `maven.test.failure.ignore` in diesen Modulen hält den Gesamtbuild grün; die Fehler stehen trotzdem in der Ausgabe.
- PowerShell: Tag `IntentionallyRed`. `run-tests.ps1` meldet sie als "ABSICHTLICH ROT" und bricht nicht ab.

Alle anderen Tests sind grün. Bleibt es dabei, nachdem ihr etwas geändert habt? Dann war der Schritt sicher.

## Herkunft und Lizenzen

Die Katas stammen aus offenen Quellen und wurden für Java 21/JUnit 6 angepasst bzw. nach PowerShell portiert. Smells und Testlücken sind absichtlich unverändert.

- Tennis, Tire Pressure, Turn Ticket Dispenser, Text Converter, Telemetry System, Leaderboard: Emily Bache, MIT
- Hero Quest: Peter Kofler, BSD
- Person: Samman Coaching (Emily Bache), MIT
- Pester 5.9.1: Pester Team, Apache 2.0

Details: je Java-Kata `NOTICE.md` (z. B. [java/tennis/NOTICE.md](java/tennis/NOTICE.md)), für PowerShell [powershell/NOTICE.md](powershell/NOTICE.md). Lizenztexte liegen als `LICENSE.txt` in jedem Kata-Ordner, z. B. [java/tennis/LICENSE.txt](java/tennis/LICENSE.txt).
