# A language: `Locale` {#intl-locale}

Level: beginner. Read first: [the guide](#fluent.intl).

`intl.locale(tag)` gives what is known of a language. The data are those of
Unicode's CLDR 48, a part of them.

| Tag | Language | Numbers | Week begins | Clock |
|---|---|---|---|---|
| `en` | English | `1,234.5` | Sunday | 12 hours |
| `uz` | Uzbek, in Latin letters | `1 234,5` | Monday | 24 |
| `tr` | Turkish | `1.234,5` | Monday | 24 |
| `kk` | Kazakh | `1 234,5` | Monday | 24 |
| `ky` | Kyrgyz | `1 234,5` | Monday | 24 |
| `az` | Azerbaijani | `1.234,5` | Monday | 24 |
| `tk` | Turkmen | `1 234,5` | Monday | 24 |
| `kaa` | Karakalpak, in Latin letters | `1 234,5` | Monday | 24 |
| `de` | German | `1.234,5` | Monday | 24 |
| `ar` | Arabic, with the digits of Egypt | `١٬٢٣٤٫٥` | Saturday | 12 |

CLDR has only a part of Karakalpak: the names of months, days and units, in
Cyrillic letters. Here they are in Latin letters; the separators, the patterns
of dates and the plural rule are those of Uzbek, and the spans of time ("3 kún
burın") are this package's own.

## Of a tag {#intl-locale.tag}

`intl.TAGS` is the list above. `intl.language_of(tag)` takes the letters at the
start of a tag, in small ones. `intl.locale` uses it, and gives English for a
language that is not in the list; ask `TAGS.contains` first to know.

```mete
const intl := @import("fluent").intl

fn main() {
	print(intl.locale("de-AT").tag)                           // de
	print(intl.locale("fr").tag)                              // en
	print(intl.TAGS.contains(intl.language_of("fr-CA")))      // false
}
```

`locale` makes the lists anew each time: keep what it gives.

## Functions {#intl-locale.functions}

| Function | Page |
|---|---|
| `plural(n, min: 0, max: 3)` | [plural categories](#intl-plurals) |
| `number(n, min: 0, max: 3, grouping: true)` | [numbers](#intl-numbers) |
| `date(d, s: Medium)`, `time(h, m, second: 0, s: Short)`, `date_time(t, date: Medium, clock: Short)` | [dates and times](#intl-dates) |
| `relative(n, unit, numeric: false)`, `ago(seconds)`, `unit_words(unit)` | [spans of time](#intl-relative) |

## Fields {#intl-locale.fields}

For a calendar, a date picker, or a program that sends the data elsewhere.
All of them may be changed in a copy of your own.

| Field | Holds |
|---|---|
| `tag` | the language |
| `decimal`, `group`, `minus` | the separators and what is before a negative number |
| `digits` | the ten digits, or an empty list for 0 to 9 |
| `months` | the names as a heading has them: `Yanvar` |
| `months_in_date` | as they stand in a date: `yanvar` |
| `months_short` | short, as in a date |
| `days`, `days_short`, `days_min` | the days from Monday: whole, short, for a calendar's column |
| `first_day` | the day the week begins with |
| `am`, `pm` | before and after noon |
| `dates`, `times` | [patterns](#intl-dates.patterns) |
| `joined`, `joined_long` | how a date and a time stand together: `{1}` the date, `{0}` the time; the second after a Full or a Long date |
| `days_near` | yesterday, today, tomorrow |
| `now` | this moment |

A calendar's heading and its columns, from the language's first day:

```mete
const intl := @import("fluent").intl

fn main() {
	let l := intl.locale("en")
	let first := l.first_day.number() - 1
	let mut row := ""
	for i in 0..7 {
		row = "{row}{l.days_min[(first + i) % 7]} "
	}
	print("{l.months[11]}: {row}")    // December: Su Mo Tu We Th Fr Sa 
}
```

`days_min` and the headings of `months` are chosen for calendars, and differ in
places from CLDR's narrow and standalone forms.
