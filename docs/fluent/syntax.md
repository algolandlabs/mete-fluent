# The syntax of `.ftl` files {#fluent-syntax}

Level: intermediate. Read first: [the guide](#fluent).

This is Fluent Syntax 1.0, all of it. What the specification calls junk is
junk here.

## Entries {#fluent-syntax.entries}

A file is a row of entries. An entry begins at the start of a line.

| Entry | Written |
|---|---|
| message | `id = value`, attributes below it, or attributes alone |
| term | `-id = value`, attributes below it; a value it must have |
| comment | `# text`, `## text`, `### text` |

An id is a letter, then letters, digits, `_` and `-`; letters are a to z in
both cases, and `Save` and `save` are two ids. Around `=` there may be
spaces.

After `#`, `##` or `###` stands a space or the end of the line. Comments are
passed over: `parse` does not keep them.

## Patterns {#fluent-syntax.patterns}

The value of a message is a pattern: text, with placeables in braces. It
goes on in the next lines when they are indented:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
long = The first line,
    the second,
      this one two spaces in.

    A blank line stays.
below =
    May begin on the next line.
`))
	let mut errors: [..]str
	print(b.format("long", {}, errors))
	// The first line,
	// the second,
	//   this one two spaces in.
	//
	// A blank line stays.
	print(b.format("below", {}, errors))    // May begin on the next line.
}
```

- The indent that all the lines below the first share is taken away; the
  first line, beside `=`, does not count.
- Spaces after `=` and at the pattern's end are not of it, nor are blank
  lines at either end. Spaces at the end of a line inside it are.
- An indent is spaces. A tab is a character of the text, and does not indent.
- A line inside a pattern cannot begin with `[`, `*`, `.` or `}`; it can with
  `{`, even without an indent.
- `{` and `}` cannot stand in text.

What cannot be written as text is written as a string: `{ "{" }`, `{ "[" }`,
`{ "" }` to keep spaces at an end.

## Placeables {#fluent-syntax.placeables}

Between `{` and `}`, with spaces and line breaks where you like:

| Written | Is |
|---|---|
| `"text"` | the text; [escapes](#fluent-syntax.escapes) |
| `42`, `-3.50` | the number, with at least the digits written: `3.50` stays `3.50` |
| `$name` | what the program gave |
| `id`, `id.attr` | the value or an attribute of another message |
| `-id`, `-id(case: "genitive")` | the value of a term, with what it is given |
| `NAME($x, option: "value")` | what a [function](#fluent-functions) makes |
| `{ … }` | a placeable inside |
| `x -> …` | a [select expression](#fluent-syntax.select) |

`-id.attr`, an attribute of a term, can stand only before `->`.

Arguments are first those without a name, then those with one. A named
argument is a string or a number written there, never a variable, and no name
comes twice. A function's name is in capitals. A comma may follow the last
argument.

## Select expressions {#fluent-syntax.select}

```text
emails = { $n ->
    [0] No e-mail
    [one] One e-mail
   *[other] { $n } e-mails
}
```

- Before `->`: a string, a number, a variable, a function or an attribute of
  a term. Not a message, not the value of a term, not a placeable in its own
  braces.
- Each variant is on a line of its own, and the closing brace on one after
  them.
- A key is an id or a number. `[1.0]` is the same key as `[1]`.
- One variant, no more and no fewer, has `*`: it is taken when none fits.
- A variant's value is a pattern, and may have a select expression in it.

Which variant is taken: [a bundle](#fluent-bundle.select).

## Escapes {#fluent-syntax.escapes}

In a string only; in text a backslash is a backslash.

| Written | Is |
|---|---|
| `\"` | `"` |
| `\\` | `\` |
| `\u00A0` | the character with this number, four hexadecimal digits |
| `\U01F600` | the same with six |

A number that is no character's (`\uD800`, `\U110000`) is U+FFFD, the
replacement character. A string ends on the line it begins on.

## Line ends {#fluent-syntax.lines}

`\n` and `\r\n` end a line; in a message's text both are `\n`. A `\r` alone
is a character. A byte order mark at the start of a file is not taken away:
the first entry would be junk, so save the files without it.
