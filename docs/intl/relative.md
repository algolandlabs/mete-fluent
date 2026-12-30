# Spans of time {#intl-relative}

Level: beginner. Read first: [`Locale`](#intl-locale), [plural categories](#intl-plurals).

## `relative` {#intl-relative.relative}

```text
locale.relative(n: i64, unit: Unit, numeric: bool = false) -> str
```

`n` units from now: after now when it is above 0, before when below. 0 is
written as the future: `in 0 hours`. `Unit` is `Second`, `Minute`, `Hour`,
`Day`, `Week`, `Month`, `Year`.

For days, -1, 0 and 1 are words, unless `numeric`:

```mete
const intl := @import("fluent").intl

fn main() {
	let en := intl.locale("en")
	print(en.relative(3, intl.Unit.Hour))                   // in 3 hours
	print(en.relative(-1, intl.Unit.Day))                   // yesterday
	print(en.relative(-1, intl.Unit.Day, numeric: true))    // 1 day ago
	print(intl.locale("tr").relative(-3, intl.Unit.Day))    // 3 gün önce
	print(intl.locale("uz").relative(2, intl.Unit.Week))    // 2 haftadan keyin
}
```

## `ago` {#intl-relative.ago}

```text
locale.ago(seconds: i64) -> str
```

Takes seconds from now (below 0 for the past) and the largest unit that fits:

| Up to | Unit |
|---|---|
| 1 minute | seconds |
| 1 hour | minutes |
| 1 day | hours |
| 7 days | days |
| 30 days | weeks |
| 365 days | months, of 30 days |
| | years, of 365 days |

Parts of a unit are cut off: 119 seconds are a minute.

```mete
const intl := @import("fluent").intl

fn main() {
	let en := intl.locale("en")
	print(en.ago(-119))             // 1 minute ago
	print(en.ago(7200))             // in 2 hours
	print(en.ago(-86400))           // yesterday
	print(en.ago(-40 * 86400))      // 1 month ago
	print(en.now)                   // now
}
```

It counts seconds, not the days of a calendar: 23 hours ago are hours, though
it was yesterday. For the last seconds a program may rather show `now`.

## `unit_words` {#intl-relative.words}

Gives the texts of a unit, for the future and for the past, by plural
category (`Plural.at()`), with `{0}` for the number. An empty one means that
the last, of `Other`, is taken. It is for programs that send the texts
elsewhere, to a page that counts by itself.

```mete
const intl := @import("fluent").intl

fn main() {
	let future, past := intl.locale("en").unit_words(intl.Unit.Day)
	print(future[intl.Plural.One.at()])      // in {0} day
	print(past[intl.Plural.Other.at()])      // {0} days ago
	print(len(past))                         // 6
}
```

## Not here {#intl-relative.not}

Words for units other than days ("last week", "next year"), short forms
("3 hr. ago"), lengths ("2 hours 5 minutes").
