# `parse` {#fluent-parse}

Level: intermediate. Read first: [the guide](#fluent), [the syntax](#fluent-syntax).

```text
fluent.parse(text: str) -> Resource
```

Reads all of `text`. It never fails: what is wrong is told in `errors`, and
the rest is there.

## `Resource` {#fluent-parse.resource}

| Field | Holds |
|---|---|
| `entries: [..]Entry` | the messages and terms, in the order of the file |
| `errors: [..]str` | a line for each mistake: `line N: …` |

An id that comes twice is there twice; [a bundle](#fluent-bundle.add) keeps
the first.

## After a mistake {#fluent-parse.junk}

An entry with a mistake is left out whole, and reading goes on at the next
line that begins with a letter, `-` or `#`. When the mistake is in an
attribute, the entry stays with its value and the attributes before that one:

```mete
const fluent := @import("fluent")

fn main() {
	let r := fluent.parse(`a = { $x
b = Fine
c = Value
    .good = Good
    .bad =
    .lost = Not read
d = Fine
`)
	for e in r.entries {
		print("{e.id} {len(e.attrs)}")
	}
	// b 0
	// c 1
	// d 0
	print(r.errors)    // ["line 1: expected }", "line 5: the attribute .bad has no value"]
}
```

The line is that where the entry, or the wrong attribute, begins. A mistake
deep in a long select expression is told with the line of its message.

## What an entry is made of {#fluent-parse.entry}

For tools that look into messages: a compiler of messages, a checker.

| Type | Fields |
|---|---|
| `Entry` | `id` (a term's with its `-`), `value`, `has_value`, `attrs` |
| `Attr` | `name`, `value` |
| `Variant` | `key`, `number` (whether the key is one), `value` |
| `Named` | `name`, `value`: one `Str` or `Num` |

A `value` is a pattern: a list of `Expr`.

| `Expr` | Is |
|---|---|
| `Text(s)` | text; two never stand side by side |
| `Str(s)` | a string literal, its escapes undone |
| `Num(n, text)` | a number, and as it was written |
| `Var(name)` | `$name`, without the `$` |
| `Msg(id, attr)` | `id` or `id.attr`; `attr` is "" when there is none |
| `Term(id, attr, named)` | `-id`; the id has its `-` |
| `Call(name, args, named)` | a function |
| `Select(on, variants, default)` | `on` is a list with one `Expr`; `default` is the place in `variants` |

A placeable inside a placeable is given as the inner one alone. The variables
a message uses:

```mete
const fluent := @import("fluent")

fn variables(p: []fluent.Expr, out: mut [..]str) {
	for e in p {
		match e {
			Var(name) => {
				if not out.contains(name) {
					out.append(name)
				}
			}
			Call(_, args, _) => variables(args, out)
			Select(on, variants, _) => {
				variables(on, out)
				for v in variants {
					variables(v.value, out)
				}
			}
			_ => {}
		}
	}
}

fn main() {
	let r := fluent.parse(`
files = { $n ->
    [one] { $user } shared a file
   *[other] { $user } shared { NUMBER($n) } files
}
`)
	let mut names: [..]str
	variables(r.entries[0].value, names)
	print(names)    // ["n", "user"]
}
```

## Not here {#fluent-parse.not}

Comments are not kept, nor are places inside an entry: `parse` serves
programs that format messages. A tool that writes `.ftl` files back needs
more than it gives.
