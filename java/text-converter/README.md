# Text Converter

## Ziel

Das Dateisystem als Fremdsystem erkennen. Lesen und Umwandeln trennen, sodass die Umwandlung ohne Datei testbar wird.

## Worum geht's

`HtmlTextConverter.convertToHtml()` liest eine Textdatei und macht daraus HTML: Sonderzeichen escapen, Zeilen mit `<br />` trennen. `HtmlPagesConverter` teilt die Datei an Zeilen mit `PAGE_BREAK` in Seiten; `getHtmlPage(page)` liefert eine Seite.

## Start

- [src/main/java/tddmicroexercises/textconvertor/HtmlTextConverter.java](src/main/java/tddmicroexercises/textconvertor/HtmlTextConverter.java)
- [src/main/java/tddmicroexercises/textconvertor/HtmlPagesConverter.java](src/main/java/tddmicroexercises/textconvertor/HtmlPagesConverter.java)
- [src/main/java/tddmicroexercises/textconvertor/StringEscapeUtils.java](src/main/java/tddmicroexercises/textconvertor/StringEscapeUtils.java)
- [src/test/java/tddmicroexercises/textconvertor/HtmlTextConverterTest.java](src/test/java/tddmicroexercises/textconvertor/HtmlTextConverterTest.java): absichtlich rot
- [src/test/java/tddmicroexercises/textconvertor/HtmlPagesConverterTest.java](src/test/java/tddmicroexercises/textconvertor/HtmlPagesConverterTest.java): absichtlich rot

```bash
cd java
./mvnw test -pl text-converter        # Windows: mvnw.cmd test -pl text-converter
```

## Aufgabe

1. Lest beide Platzhalter-Tests. Warum sind sie rot? Was sollte ein echter Test prüfen?
2. Benennt jede Stelle, an der der Code die Festplatte braucht. Welche Teile brauchen nur Text?
3. Schreibt einen ersten Test für `HtmlTextConverter`. Was kostet ein Test mit echter Datei?
4. Trennt Lesen und Umwandeln in kleinen Schritten. Tests grün, Commit.
5. Beweis: dasselbe für `HtmlPagesConverter`. Der Konstruktor ist der schwierige Teil.

## Worauf achten

- `FileReader` direkt im Code: Wer kann im Test etwas anderes hineingeben?
- Ein Konstruktor, der eine Datei liest: Was passiert schon beim Erzeugen?
- Duplicated Code: dieselbe Lese-Schleife zweimal.
- Der Dateiname ist ein Detail. Was ist die eigentliche Eingabe der Umwandlung?

## Für Schnelle

- Der Text kommt künftig aus einer Datenbank oder per HTTP. Welche Klasse müsst ihr dann ändern?
- Ist `getFilename()` fachlich nötig oder nur für den Test da?

---

Herkunft und Lizenz: [NOTICE.md](NOTICE.md), [LICENSE.txt](LICENSE.txt).
