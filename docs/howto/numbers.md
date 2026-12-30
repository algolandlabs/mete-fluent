# Messages with numbers and dates {#howto-numbers}

Level: beginner. Read first: [the guide](#fluent).

Give a message the number or the date itself, never a text you made of it:
the bundle writes it as its language does.

## A price {#howto-numbers.price}

```mete
const fluent := @import("fluent")

fn main() {
	let text := `total = { NUMBER($sum, minimumFractionDigits: 2, maximumFractionDigits: 2) }`
	for tag in ["en", "de", "ar"] {
		let mut b := fluent.Bundle.new(tag)
		let _ := b.add(fluent.parse(text))
		let mut errors: [..]str
		print(b.format("total", {"sum": fluent.Arg.Num(1234.5)}, errors))
	}
	// 1,234.50
	// 1.234,50
	// ١٬٢٣٤٫٥٠
}
```

A sign of a currency is written in the message, where the language puts it:
`total = ${ NUMBER($sum, …) }`, `total = { NUMBER($sum, …) } so‘m`.

Without `NUMBER()` a number has up to three digits after the point and no
zeros at its end.

## A year, a code {#howto-numbers.plain}

What is not a quantity must not get separators:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
since = Since { NUMBER($year, useGrouping: "false") }
order = Order { $code }
`))
	let mut errors: [..]str
	print(b.format("since", {"year": fluent.Arg.Num(2026.0)}, errors))       // Since 2026
	print(b.format("order", {"code": fluent.Arg.Str("004512")}, errors))     // Order 004512
}
```

## A date {#howto-numbers.date}

```mete
const fluent := @import("fluent")
const time := @import("std").time

fn main() -> ! {
	let when := try time.DateTime.new(2026, 12, 4, 15, 7, 0)
	let text := `
day = { $t }
long = { DATETIME($t, dateStyle: "long") }
both = { DATETIME($t, dateStyle: "short", timeStyle: "short") }
`
	let mut errors: [..]str
	for tag in ["en", "uz"] {
		let mut b := fluent.Bundle.new(tag)
		let _ := b.add(fluent.parse(text))
		for id in ["day", "long", "both"] {
			print(b.format(id, {"t": fluent.Arg.Date(when)}, errors))
		}
	}
	// Dec 4, 2026
	// December 4, 2026
	// 12/4/26, 3:07 PM
	// 4-dek, 2026
	// 4-dekabr, 2026
	// 04/12/26, 15:07
}
```

`Arg.Date` holds a wall clock's reading, without a zone: turn a moment into
the user's zone before you pass it.

All options: [functions](#fluent-functions).

## "3 days ago" {#howto-numbers.ago}

Fluent has no function for it. Make the text with `intl` and pass it:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("uz")
	let _ := b.add(fluent.parse(`changed = O‘zgargan: { $when }`))
	let when := b.locale.ago(-3 * 86400)
	let mut errors: [..]str
	print(b.format("changed", {"when": fluent.Arg.Str(when)}, errors))    // O‘zgargan: 3 kun oldin
}
```
