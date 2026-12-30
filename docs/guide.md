# mete-fluent on one page {#fluent}

Level: beginner.

`fluent` keeps the texts of a program outside its code, one file for each
language, in the format of [Project Fluent](https://projectfluent.org)
(files end in `.ftl`). A translator can say in the file what a language
needs: Arabic six forms for a count, Uzbek one. It is written in Mete
and uses only std.

## Add it {#fluent.add}

```sh
mete add algolandlabs:mete-fluent
```

The package's name is `fluent`; the repository's is `mete-fluent`.

## A message {#fluent.start}

A string in backticks is raw, so `{` can stay as it is in Fluent:

```mete
const fluent := @import("fluent")

fn main() {
	let r := fluent.parse(`
hello = Salom, { $name }!
files = { $n } ta fayl
`)
	let mut b := fluent.Bundle.new("uz")
	let _ := b.add(r)

	let mut errors: [..]str
	print(b.format("hello", {"name": fluent.Arg.Str("Ali")}, errors))    // Salom, Ali!
	print(b.format("files", {"n": fluent.Arg.Num(3.0)}, errors))         // 3 ta fayl
	print(len(errors))                                                   // 0
}
```

Three steps: `parse` reads a text, a `Bundle` holds the messages of one
language, `format` makes a text of one of them. A number is written as the
language writes it: 1500 would be `1 500` here and `1,500` in English.

## A count {#fluent.count}

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
files = { $n ->
    [0] No files
    [one] One file
   *[other] { $n } files
}
`))
	let mut errors: [..]str
	for n in [0.0, 1.0, 3.0] {
		print(b.format("files", {"n": fluent.Arg.Num(n)}, errors))
	}
	// No files
	// One file
	// 3 files
}
```

The program gives a number; which form it takes is the file's matter:
[messages with a count](#howto-plurals).

## Nothing panics {#fluent.wrong}

A mistake in a file is passed over and reported with its line. What is
missing while a message is formatted is written in braces and reported. There
is a text to show in every case:

```mete
const fluent := @import("fluent")

fn main() {
	let r := fluent.parse(`ok = Fine
this is no message
hello = Hello, { $name }!
`)
	print(r.errors)                          // ["line 2: expected = after this"]
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(r)
	let mut errors: [..]str
	print(b.format("hello", {}, errors))     // Hello, {$name}!
	print(b.format("bye", {}, errors))       // {bye}
	print(errors)                            // ["no variable $name", "no message bye"]
}
```

## Without messages {#fluent.intl}

`fluent.intl` writes numbers, dates and spans of time in a language, for a
program that has no `.ftl` files too:

```mete
const intl := @import("fluent").intl
const std := @import("std")

fn main() -> ! {
	let d := try std.time.Date.new(2026, 12, 4)
	print(intl.locale("uz").date(d, s: intl.Style.Long))       // 4-dekabr, 2026
	print(intl.locale("de").number(1234.5))                    // 1.234,5
	print(intl.locale("en").relative(-3, intl.Unit.Day))       // 3 days ago
}
```

The languages are English, Uzbek, Turkish, Kazakh, Kyrgyz, Azerbaijani,
Turkmen, Karakalpak, German and Arabic.

## All there is {#fluent.items}

| Item | Does |
|---|---|
| `parse(text)` | a `Resource`: the entries of a `.ftl` text and its mistakes |
| `Bundle.new(tag)`, `add`, `has`, `ids`, `format` | the messages of one language |
| `Arg` | what a message is given: `Str`, `Num`, `Date` |
| `Entry`, `Attr`, `Expr`, `Named`, `Variant` | a message as `parse` read it, for tools |
| `intl.locale(tag)` | a `Locale`: `plural`, `number`, `date`, `time`, `date_time`, `relative`, `ago` |
| `intl.TAGS`, `intl.language_of(tag)` | the languages there are; the language of "pt-BR" |

`mete doc fluent` lists them with their signatures.

## Next {#fluent.next}

- [Files](#howto-files), [choosing a language](#howto-language),
  [counts](#howto-plurals), [numbers and dates](#howto-numbers),
  [names](#howto-terms), [checking the files](#howto-check).
- All of the language of `.ftl` files: [the syntax](#fluent-syntax).
- [How it works](#internals-overview).
