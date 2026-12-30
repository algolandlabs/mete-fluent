# Checking the files {#howto-check}

Level: intermediate. Read first: [files](#howto-files), [a language](#howto-language).

Mistakes in translations are found by a test, not by a user. Three things are
worth a test in your program.

## The files read without a mistake {#howto-check.syntax}

```mete {.skip}
test "the messages have no mistakes" {
	for tag in ["en", "uz", "tr"] {
		let raw := try std.fs.read_file("locales/{tag}.ftl")
		assert(fluent.parse(str.from_utf8(raw) else "").errors == [])
	}
}
```

From a shell, with this package's sources at hand:
`mete run --release tests/tool.mete -- check FILE...` prints them and ends with
exit code 1 when there are any.

## Every language has every message {#howto-check.missing}

```mete
const fluent := @import("fluent")

// The ids of `all` that `some` does not have.
fn missing(all: fluent.Resource, some: fluent.Resource) -> [..]str {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(some)
	let mut out: [..]str
	for e in all.entries {
		// (A term is a language's own matter.)
		if e.id.starts_with("-") {
			continue
		}
		if e.has_value and not b.has(e.id) {
			out.append(e.id)
		}
		for a in e.attrs {
			if not b.has(e.id, attr: a.name) {
				out.append("{e.id}.{a.name}")
			}
		}
	}
	out
}

fn main() {
	let en := fluent.parse("save = Save\n    .title = Save it\nopen = Open\n")
	let uz := fluent.parse("save = Saqlash\n")
	print(missing(en, uz))    // ["save.title", "open"]
	print(missing(uz, en))    // []
}
```

The second line of `main` finds the opposite: messages that nobody needs any
more.

## No message lacks what it uses {#howto-check.errors}

Format every message with the arguments your program gives, and see that
`errors` stays empty. This finds a variable written `$nmae`, a reference to a
message that was renamed and a function that is not there:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`hello = Hello, { $nmae }!`))
	let args := {"name": fluent.Arg.Str("Ali"), "n": fluent.Arg.Num(1.0)}
	for id in b.ids() {
		let mut errors: [..]str
		let _ := b.format(id, args, errors)
		if len(errors) > 0 {
			print("{id}: {errors}")    // hello: ["no variable $nmae"]
		}
	}
}
```

Only the variants that are chosen are looked at. For messages with a count,
do it with 0, 1, 2, 5 and 1.5.

## In a running program {#howto-check.log}

Write `errors` to the log and show the text all the same. A message with
`{$name}` in it is better than none.
