# Messages in files {#howto-files}

Level: beginner. Read first: [the guide](#fluent).

One folder, one file for each language, named by its tag:

```text
locales/en.ftl
locales/uz.ftl
locales/tr.ftl
```

## Inside the program {#howto-files.embed}

`@embed` puts a file into the program when it is built, so there is nothing
to install beside it. This is what most programs want:

```mete {.skip}
const fluent := @import("fluent")

const UZ := @embed("locales/uz.ftl")

fn messages() -> fluent.Bundle {
	let mut b := fluent.Bundle.new("uz")
	let _ := b.add(fluent.parse(str.from_utf8(UZ) else ""))
	b
}
```

## Read when the program starts {#howto-files.disk}

For files that a user may change:

```mete
const fluent := @import("fluent")
const std := @import("std")
const fs := std.fs

fn load(path: str, tag: str) -> std.io.IoError!fluent.Bundle {
	let raw := try fs.read_file(path)
	let r := fluent.parse(str.from_utf8(raw) else "")
	for e in r.errors {
		print("{path}: {e}")
	}
	let mut b := fluent.Bundle.new(tag)
	let _ := b.add(r)
	b
}

fn main() -> ! {
	let path := "{fs.temp_dir()}/fluent-docs-uz.ftl"
	try fs.write_file(path, "save = Saqlash\n".bytes())
	let b := try load(path, "uz")
	let mut errors: [..]str
	print(b.format("save", {}, errors))    // Saqlash
	try fs.remove_file(path)
}
```

A text that is not UTF-8 is read here as an empty file; a program may want to
say so instead.

## Several files for one language {#howto-files.many}

Add each of them to the same bundle. An id that is there already is kept, and
`add` names it:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse("save = Save\nopen = Open\n"))
	print(b.add(fluent.parse("save = Store\nclose = Close\n")))    // ["save is there already"]
	print(b.ids())                                                 // ["save", "open", "close"]

	// The later one wins, for a file of the user's own words.
	let _ := b.add(fluent.parse("save = Keep\n"), over: true)
	let mut errors: [..]str
	print(b.format("save", {}, errors))                            // Keep
}
```

A message may refer to one of another file: references are looked up when the
message is formatted, not when it is added.

## Once, not for every message {#howto-files.once}

Read the files and make the bundles once, and keep them: a message takes about
a microsecond, a file of a thousand messages several hundred
([performance](#fluent-limits.speed)).
