# mete-fluent: the documentation {#fluent-docs}

`fluent` reads Project Fluent's `.ftl` files and formats their messages, in
Mete. It uses only std. The pages are written as those of Mete are (its
`docs/README.md`): sections have ids, and every `mete` block without `.skip`
is a program that `mete doc --test` runs.

## The pages {#fluent-docs.pages}

| Page | Read it when |
|---|---|
| [guide.md](guide.md) | you want all of it on one page, short |
| [howto/files.md](howto/files.md) | your messages are in files, or are to be inside the program |
| [howto/language.md](howto/language.md) | you choose a language, and one to fall back to |
| [howto/plurals.md](howto/plurals.md) | a message has a count in it |
| [howto/numbers.md](howto/numbers.md) | a message has a price, a number or a date in it |
| [howto/terms.md](howto/terms.md) | a name comes in many messages, or changes its form |
| [howto/check.md](howto/check.md) | you want to find mistakes and missing translations before users do |
| [fluent/syntax.md](fluent/syntax.md) | you write `.ftl` files: all of the language |
| [fluent/parse.md](fluent/parse.md) | `parse` and what it gives |
| [fluent/bundle.md](fluent/bundle.md) | `Bundle` and `Arg`: exactly what they do |
| [fluent/functions.md](fluent/functions.md) | `NUMBER()` and `DATETIME()` |
| [fluent/errors.md](fluent/errors.md) | a message comes out with `{…}` in it, or a file has mistakes |
| [fluent/limits.md](fluent/limits.md) | limits, speed, what is not here, what differs from other implementations |
| [intl/locale.md](intl/locale.md) | the languages there are, and what is known of each |
| [intl/plurals.md](intl/plurals.md) | plural categories, language by language |
| [intl/numbers.md](intl/numbers.md) | a number as text |
| [intl/dates.md](intl/dates.md) | dates and times as text |
| [intl/relative.md](intl/relative.md) | "3 days ago", "tomorrow" |
| [internals/overview.md](internals/overview.md) | you want to know how it is built |
| [internals/parser.md](internals/parser.md) | how a file is read, and goes on after a mistake |
| [internals/patterns.md](internals/patterns.md) | how the text of many lines gets its indent |
| [internals/resolver.md](internals/resolver.md) | how a message is formatted, and stopped |
| [internals/numbers.md](internals/numbers.md) | how a number is rounded |
| [internals/languages.md](internals/languages.md) | you add a language |
| [internals/testing.md](internals/testing.md) | you change anything |

## Checking {#fluent-docs.check}

    mete doc --check docs                          # ids, links, the list of the book
    TMPDIR=$PWD/tests/docs mete doc --test docs    # every block of the pages

`mete doc` runs a block in a temporary folder; `TMPDIR` puts that beside
`tests/docs/mete.toml`, where `@import("fluent")` is found.
