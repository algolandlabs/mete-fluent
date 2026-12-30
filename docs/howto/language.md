# Choosing a language {#howto-language}

Level: beginner. Read first: [the guide](#fluent), [files](#howto-files).

A bundle is one language. A program that speaks several holds a bundle for
each and asks the right one.

## Of a tag {#howto-language.tag}

Systems and browsers name a language with a region, a script, an encoding.
`intl.language_of` takes the language alone:

```mete
const intl := @import("fluent").intl

fn main() {
	print(intl.language_of("tr-TR"))            // tr
	print(intl.language_of("uz_UZ.UTF-8"))      // uz
	print(intl.TAGS)                            // ["en", "uz", "tr", "kk", "ky", "az", "tk", "kaa", "de", "ar"]
}
```

The region is not used: `en-GB` writes dates as `en` does, which is as the
United States do.

## Of the system {#howto-language.system}

```mete {.skip}
const intl := @import("fluent").intl
const os := @import("std").os

fn system_language() -> str {
	for name in ["LC_ALL", "LC_MESSAGES", "LANG"] {
		let tag := intl.language_of(os.env(name) else "")
		if intl.TAGS.contains(tag) {
			return tag
		}
	}
	"en"
}
```

## Falling back {#howto-language.fallback}

A translation is seldom whole. Ask each language in turn which has the
message:

```mete
const fluent := @import("fluent")

fn say(bundles: []fluent.Bundle, id: str, args: map[str]fluent.Arg) -> str {
	let mut errors: [..]str
	for b in bundles {
		if b.has(id) {
			return b.format(id, args, errors)
		}
	}
	id
}

fn bundle(tag: str, text: str) -> fluent.Bundle {
	let mut b := fluent.Bundle.new(tag)
	let _ := b.add(fluent.parse(text))
	b
}

fn main() {
	let bundles := [
		bundle("uz", "save = Saqlash\n"),
		bundle("en", "save = Save\nopen = Open\n"),
	]
	print(say(bundles, "save", {}))    // Saqlash
	print(say(bundles, "open", {}))    // Open
	print(say(bundles, "gone", {}))    // gone
}
```

Do not put two languages into one bundle to get this: the numbers and plural
forms of the English message would be Uzbek ones.

A message inside another (`{ save }`) is looked for in the same bundle only.

## A language without data {#howto-language.other}

`Bundle.new("fr")` works: the messages are French, but numbers, dates and
plural categories are those of English. For French that is wrong for 0 and
1.5, which French counts as one. [Adding a language](#internals-languages) is
a page of data.
