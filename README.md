# Typst triangle puzzle

This repo contains a [Typst](https://typst.app) template that creates triangle puzzles in the style of popularized by the [Tarsia software](http://www.mmlsoft.com/index.php/products/tarsia)[^1]. 

*The rest of the instructions for this repo will be written in Norwegian.*

## Hva er dette?
Dette er en mal som generer puslespill som kan brukes i undervisning. Elevene får utdelt brikker eller et ark hvor de må klippe ut brikkene, og så må de legge puslespillet slik at kantene passer overens med hverandre.

Denne malen genererer et puslespill med 18 biter. Hver brikke er også formet som en likesidet trekant, og brikkene skal legges slik at kantene passer med hverandre. For eksempel kan kantene inneholde begreper og passende forklaringer, eller de kan inneholde to matematiske uttrykk med samme verdi. 

Malen genererer to sider. Den første siden er til elevene, den andre siden inneholder fasiten.

## Bruk

### Kom i gang
Typst er et programmeringsspråk som genererer dokumenter. Du kan installere Typst på din egen datamaskin, men de fleste brukere vil nok foretrekke å heller bruke nettleseren til å lage Typst-prosjekter.

1. Gå til [typst.app](https://typst.app) og opprett en brukerkonto. Det er gratis.
2. Opprett et nytt prosjekt.
3. Kopier koden fra malen `main.typ` i dette repoet. Det enkleste er å gå til [https://raw.githubusercontent.com/stalegjelsten/typst-tarsia/main/main.typ](https://raw.githubusercontent.com/stalegjelsten/typst-tarsia/main/main.typ) og kopiere all teksten.
4. Lim inn koden i ditt nye Typst-prosjekt

### Lage nye puslespill

Hvert puslespill består av 18 oppgaver. Oppgavene er definert i et Typst array som heter `problems`. Hver oppgave er et eget array som består av to elementer som hører sammen. 

```
#let problems = (
  ([Oppgave 1], [Svar 1]),
  ([Oppgave 2], [Svar 2]),
   --- flere oppgaver ---
  ([Oppgave 18], [Svar 18]),
)
```

Legg merke til bruken av `()` og `[]`. Inni `[]` kan du skive tekst som vises direkte i oppgavene. `()` brukes til å avgrense hvilke oppgaver og svar som hører sammen.

Hvis du vil skrive matematikk så bør du bruke [matematikkmodusen](https://typst.app/docs/reference/math/) til Typst.




[^1]: This is a great resource for learning how to utilize your puzzles: https://mrbartonmaths.com/teachers/rich-tasks/tarsia-jigsaw.html


