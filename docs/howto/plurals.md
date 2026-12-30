# Messages with a count {#howto-plurals}

Level: beginner. Read first: [the guide](#fluent).

"1 file", "2 files": in code this is an `if`, and it is wrong in the next
language. In Fluent the message itself chooses.

## The select expression {#howto-plurals.select}

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
emails = { $n ->
    [0] No new e-mail
    [one] One new e-mail
   *[other] { $n } new e-mails
}
`))
	let mut errors: [..]str
	for n in [0.0, 1.0, 2.0, 1234.0] {
		print(b.format("emails", {"n": fluent.Arg.Num(n)}, errors))
	}
	// No new e-mail
	// One new e-mail
	// 2 new e-mails
	// 1,234 new e-mails
}
```

- `[0]` is that number and no other.
- `[one]` is a plural category of the language. English has two, `one` and
  `other`; Arabic has all six.
- `*` marks the default: what is taken when nothing else fits. There must be
  one.

The first variant that fits is taken, from the top. Put exact numbers above
categories: with `[one]` first, `[1]` below it is never reached.

## Which categories a language needs {#howto-plurals.which}

| Language | Write | For |
|---|---|---|
| en, de | `one`, `other` | 1; the rest |
| uz, tr, kk, ky, az, tk, kaa | `other` | everything: the noun stays the same after a number |
| ar | `zero`, `one`, `two`, `few`, `many`, `other` | 0; 1; 2; 3–10; 11–99; 100 |

The rules exactly: [plural categories](#intl-plurals).

## The number must be a number {#howto-plurals.number}

`Arg.Str("1")` is a string and is compared as one: it fits `[one]` only if the
string is "one". Pass `Arg.Num`. When only a string is at hand, `NUMBER()`
in the message reads it:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
as-is = { $n ->
    [one] one
   *[other] other
}
read = { NUMBER($n) ->
    [one] one
   *[other] other
}
`))
	let mut errors: [..]str
	let args := {"n": fluent.Arg.Str("1")}
	print(b.format("as-is", args, errors))    // other
	print(b.format("read", args, errors))     // one
}
```

## By how it is written {#howto-plurals.digits}

A category belongs to the number as it is read aloud: "1 star", but "1.0
stars". When a message shows digits after the point, select by the same
`NUMBER()`:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
rating = { NUMBER($n, minimumFractionDigits: 1) ->
    [one] { NUMBER($n, minimumFractionDigits: 1) } star
   *[other] { NUMBER($n, minimumFractionDigits: 1) } stars
}
`))
	let mut errors: [..]str
	print(b.format("rating", {"n": fluent.Arg.Num(1.0)}, errors))    // 1.0 stars
}
```

## Select by a word {#howto-plurals.word}

The same expression chooses by a string, for a gender or a state:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
shared = { $who ->
    [female] She shared a photo.
    [male] He shared a photo.
   *[other] They shared a photo.
}
`))
	let mut errors: [..]str
	print(b.format("shared", {"who": fluent.Arg.Str("female")}, errors))    // She shared a photo.
	print(b.format("shared", {"who": fluent.Arg.Str("unknown")}, errors))   // They shared a photo.
}
```
