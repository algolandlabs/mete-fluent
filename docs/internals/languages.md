# Adding a language {#internals-languages}

Level: advanced. Read first: [`Locale`](#intl-locale), [plural categories](#intl-plurals).

A language is a function in `intl.mete` that gives a `Locale`, and a line in
three other places. French as an example.

## 1. The data {#internals-languages.data}

```text
fn fr() -> Locale {
	Locale{
		tag: "fr",
		decimal: ",",
		group: "\u{202f}",
		months: …,
		…
	}
}
```

Take them from CLDR, `common/main/fr.xml`:

| Field | In CLDR |
|---|---|
| `decimal`, `group`, `minus` | `numbers/symbols` |
| `months_in_date`, `months_short` | `calendar[gregorian]/months`, `format`, wide and abbreviated |
| `months` | the same, `stand-alone`, with the capital a heading has |
| `days`, `days_short` | `days`, `format`, wide and abbreviated; from Monday, not from Sunday |
| `days_min` | what calendars show, one to three letters |
| `am`, `pm` | `dayPeriods` |
| `dates`, `times` | `dateFormats`, `timeFormats`; of the times the medium and the short |
| `joined`, `joined_long` | `dateTimeFormats`: the medium one, and `atTime` of the long |
| `days_near` | `fields/day`, relative -1, 0, 1 |
| `now` | `fields/second`, relative 0 |
| `units` | `fields`, `relativeTime`, future and past |
| `first_day` | `supplemental/weekData` |

A field that is as in English can be left out, if it has a default there.

`units` has seven `UnitWords`, seconds to years. `same` makes one of a text for
every number, `one_other` of two; a language with more has a function of its
own, as `ar_unit`.

## 2. The rule {#internals-languages.rule}

`plural_of` has a line for each language, from CLDR's
`supplemental/plurals.xml`. It gets the digits, not the number:

| In CLDR | Here |
|---|---|
| `i = 1 and v = 0` | `one and frac == ""` |
| `n = 1` | `one and even` |
| `i % 100` | `m100` |
| `v = 0` | `frac == ""` |

The last line, for all others, is English's rule.

## 3. The tag {#internals-languages.tag}

Into `TAGS` and into the `match` of `locale`.

## 4. The tests {#internals-languages.tests}

`testdata/intl.txt` compares every language with `Intl` of Node, but for
Karakalpak, which Node does not have: that has a test of its own. The lines:

```text
number|fr|1234.5|0|3|1 234,5            number, min, max
plural|fr|1.5|0|3|one                   number, min, max
relative|fr|-1|3|0|il y a 1 jour        number, unit (0 seconds to 6 years)
date|fr|12|1|2|4 décembre 2026 à 15:07  the month of 2026-12-04 15:07:09, date style, time style
```

Styles of a date are 0 to 3, Full to Short; those of a time 0 none, 1 Medium, 2
Short. Make the lines with `Intl.NumberFormat`, `Intl.PluralRules`,
`Intl.RelativeTimeFormat` and `Intl.DateTimeFormat` of a Node that has the CLDR
you took the data from (`process.versions.cldr`), and for the numbers those
that are there for the other languages. A difference is a mistake in the
data, or it is meant and is told in [`Locale`](#intl-locale).
