# `Bundle` and `Arg` {#fluent-bundle}

Level: intermediate. Read first: [the guide](#fluent), [`parse`](#fluent-parse).

A `Bundle` holds the messages of one language and formats them.

| Function | Does |
|---|---|
| `Bundle.new(tag)` | an empty bundle for a language |
| `add(resource, over: false)` | adds entries; gives a line for each id that was there already |
| `has(id, attr: "")` | whether there is such a value, or attribute |
| `ids()` | all ids, terms' too, in the order they were added |
| `format(id, args, errors, attr: "")` | the text |
| `locale` (a field) | the bundle's [`Locale`](#intl-locale) |

## `Bundle.new` {#fluent-bundle.new}

`tag` may have a region and more (`tr-TR`, `uz_UZ.UTF-8`); only the language
is used. For a language without data the bundle writes numbers and dates, and
counts, as English does.

`locale` may be changed after that, for a user who wants another separator:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	b.locale.group = "'"
	let _ := b.add(fluent.parse("n = \{ $n \}"))
	let mut errors: [..]str
	print(b.format("n", {"n": fluent.Arg.Num(1234567.0)}, errors))    // 1'234'567
}
```

## `add` {#fluent-bundle.add}

Without `over` the first entry with an id stays, with it the last; an entry
is replaced whole, attributes and all. This holds for two of one id in one
file too. The resource is copied and can be used again.

## `has` {#fluent-bundle.has}

`has(id)` asks for a value: it is `false` for a message of attributes alone.
`has(id, attr: "title")` asks for that attribute.

## `format` {#fluent-bundle.format}

Always gives a text. What went wrong is added to `errors`, one line each;
the list is not emptied first. The lines and what the text shows then:
[errors](#fluent-errors).

`args` holds the variables by name, without `$`. More than a message uses is
no mistake.

| `Arg` | Holds | Written as |
|---|---|---|
| `Str(s)` | a string | itself |
| `Num(n)` | an `f64` | a number of the language, up to 3 digits after the point |
| `Date(t)` | a `std.time.DateTime` | the date in style Medium |

An `f64` holds whole numbers up to 2^53 exactly. Give a longer one, an
account's number, as `Str`.

Text is put in as it is: a `{` in an argument is no placeable, and nothing
is escaped for HTML. A program that makes HTML escapes the text it gets.

## Which variant is taken {#fluent-bundle.select}

The first from the top that fits, else the default.

| What is selected by | Fits |
|---|---|
| a string | an id with the same letters |
| a number | a number of the same value; an id that is its [plural category](#intl-plurals) |
| a date, something missing | nothing: the default is taken |

A string is not made a number: `Str("1")` does not fit `[1]`.

A pattern of one placeable alone keeps its value, so a message can hold a
number for others to select by; a pattern of more is a string.

## Messages inside messages {#fluent-bundle.inside}

`{ other }` sees the same arguments. `{ -term(x: "1") }` sees only what is in
its parentheses, and so does everything that the term refers to. A term that
the program itself formats (`format("-brand", …)`) sees the arguments, as a
message does.

## Threads {#fluent-bundle.threads}

`format` changes nothing in the bundle and keeps nothing: there is no cache
to fill.
