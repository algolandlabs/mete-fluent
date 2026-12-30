# Functions {#fluent-functions}

Level: intermediate. Read first: [numbers and dates](#howto-numbers), [`Bundle`](#fluent-bundle).

There are two, those that Fluent has itself. Options are named as those of
JavaScript's `Intl` are.

## `NUMBER` {#fluent-functions.number}

`NUMBER($n)` takes one argument: a number, or a string that holds one
(`"12.5"`, with a point).

| Option | Values | Without it |
|---|---|---|
| `minimumFractionDigits` | 0 to 100 | 0 |
| `maximumFractionDigits` | 0 to 100 | 3 |
| `useGrouping` | `"false"` for none, anything else for thousands | `"true"` |

- When the least is more than the most, both are the least. When only
  `maximumFractionDigits` is written, it brings the least down to it.
- A number that comes from another `NUMBER()` or from a literal keeps its
  options, and new ones are put over them.
- The result is still a number, and can be selected by.

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
plain = { NUMBER($n) }
fixed = { NUMBER($n, minimumFractionDigits: 2, maximumFractionDigits: 2) }
whole = { NUMBER($n, maximumFractionDigits: 0) }
flat = { NUMBER($n, useGrouping: "false") }
kept = { NUMBER(7.50, maximumFractionDigits: 1) }
`))
	let mut errors: [..]str
	for id in b.ids() {
		print(b.format(id, {"n": fluent.Arg.Num(1234.5678)}, errors))
	}
	// 1,234.568
	// 1,234.57
	// 1,235
	// 1234.568
	// 7.5
	print(len(errors))    // 0
}
```

## `DATETIME` {#fluent-functions.datetime}

`DATETIME($t)` takes one argument: a date that the program gave.

| Option | Values |
|---|---|
| `dateStyle` | `"full"`, `"long"`, `"medium"`, `"short"` |
| `timeStyle` | the same; full, long and medium show the seconds |

With one of them only that part is written; with none, the date in medium. A
second `DATETIME()` around the first forgets the first's options.

```mete
const fluent := @import("fluent")
const time := @import("std").time

fn main() -> ! {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
full = { DATETIME($t, dateStyle: "full") }
clock = { DATETIME($t, timeStyle: "short") }
both = { DATETIME($t, dateStyle: "long", timeStyle: "medium") }
none = { DATETIME($t) }
`))
	let when := try time.DateTime.new(2026, 12, 4, 15, 7, 9)
	let mut errors: [..]str
	for id in b.ids() {
		print(b.format(id, {"t": fluent.Arg.Date(when)}, errors))
	}
	// Friday, December 4, 2026
	// 3:07 PM
	// December 4, 2026 at 3:07:09 PM
	// Dec 4, 2026
}
```

How each language writes the styles: [dates](#intl-dates).

## An option that is wrong {#fluent-functions.wrong}

An option that is not in the tables, or with a value that is not, is reported
and left out; the rest is done.

## Not here {#fluent-functions.not}

- `style: "percent"`, currencies, units, significant digits, `weekday`,
  `month` and the other parts of a date by themselves, time zones.
- Functions of the program's own. Make the text in the program and give it as
  `Str`.
