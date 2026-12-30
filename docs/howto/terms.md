# Names that come again {#howto-terms}

Level: intermediate. Read first: [the guide](#fluent), [counts](#howto-plurals).

A name of a product stands in many messages. Write it once, as a term: an
entry whose id begins with `-`.

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
-brand = Quill
about = About { -brand }
quit = Quit { -brand }
`))
	let mut errors: [..]str
	print(b.format("about", {}, errors))    // About Quill
	print(b.format("quit", {}, errors))     // Quit Quill
}
```

A term is for other messages; a program should not format one itself.

## A name that changes its form {#howto-terms.case}

In Uzbek a name has cases. The term chooses by what the message gives it:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("uz")
	let _ := b.add(fluent.parse(`
-app = { $case ->
   *[nominative] Pochta
    [genitive] Pochtaning
    [locative] Pochtada
}
open = { -app(case: "genitive") } sozlamalarini oching
in = { -app(case: "locative") } qidirish
name = { -app }
`))
	let mut errors: [..]str
	print(b.format("open", {}, errors))    // Pochtaning sozlamalarini oching
	print(b.format("in", {}, errors))      // Pochtada qidirish
	print(b.format("name", {}, errors))    // Pochta
	print(len(errors))                     // 0
}
```

A term sees only what is in its parentheses. The variables of the program do
not reach it, and one that it was not given is no mistake: the default is
taken.

## What a name asks of the words around it {#howto-terms.attribute}

An attribute of a term is a note for messages of the same language, here its
gender. It can be selected by, not shown:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("de")
	let _ := b.add(fluent.parse(`
-app = Post
    .gender = feminine
new = { -app.gender ->
    [masculine] Der neue
    [feminine] Die neue
   *[other] Das neue
} { -app } ist da
`))
	let mut errors: [..]str
	print(b.format("new", {}, errors))    // Die neue Post ist da
}
```

## Several texts of one thing {#howto-terms.widget}

A button has a caption, a hint and a name for screen readers. Attributes of a
message keep them together:

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("en")
	let _ := b.add(fluent.parse(`
save = Save
    .title = Save the file (Ctrl+S)
    .label = Save
`))
	let mut errors: [..]str
	print(b.format("save", {}, errors))                    // Save
	print(b.format("save", {}, errors, attr: "title"))     // Save the file (Ctrl+S)
	print(b.has("save", attr: "accesskey"))                // false
}
```
