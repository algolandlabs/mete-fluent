# mete-fluent

[Project Fluent](https://projectfluent.org) for any
[Mete](https://github.com/algolandlabs/mete) program: messages in `.ftl` files,
one for each language, read and formatted; and what a language does with
numbers, dates and counts. Only std is used.

```sh
mete add algolandlabs:mete-fluent
```

```mete
const fluent := @import("fluent")

fn main() {
	let mut b := fluent.Bundle.new("uz")
	let _ := b.add(fluent.parse(`
files = { $n ->
    [0] Fayl yoʻq
   *[other] { $n } ta fayl
}
`))
	let mut errors: [..]str
	print(b.format("files", {"n": fluent.Arg.Num(3.0)}, errors))    // 3 ta fayl
	print(b.locale.ago(-7200))                                      // 2 soat oldin
}
```

- All of Fluent Syntax 1.0, tried on the specification's own files: terms,
  attributes, select expressions by a string, a number or a plural category,
  `NUMBER()` and `DATETIME()`.
- Mistakes never stop a program: a wrong entry is reported with its line and
  passed over, and a message always gives a text.
- Safe with files of strangers: no panic, and limits on nesting and growth.
- `intl`: plurals, numbers, dates and relative times by CLDR, for English,
  Uzbek, Turkish, Kazakh, Kyrgyz, Azerbaijani, Turkmen, Karakalpak, German and
  Arabic. It works without messages too.

A file of 1,000 messages is read in 0.8 ms, a message is formatted in 0.8 µs (one
core of an Apple M2 Pro).

## Documentation

[docs/](docs/README.md): [the guide](docs/guide.md), pages by task
([files](docs/howto/files.md), [choosing a language](docs/howto/language.md),
[counts](docs/howto/plurals.md), [numbers and dates](docs/howto/numbers.md),
[names](docs/howto/terms.md), [checking the files](docs/howto/check.md)), the
reference, and [how it works](docs/internals/overview.md) inside. To change the
package, begin with [testing](docs/internals/testing.md).

## Licence

[Apache License 2.0](LICENSE) with the LLVM Exceptions, as Mete itself. The data of
the languages are Unicode's CLDR (Unicode License), some of the test files Project
Fluent's (Apache License 2.0): [NOTICE](NOTICE).
