# How it is built {#internals-overview}

Level: advanced. Read first: [`parse`](#fluent-parse), [`Bundle`](#fluent-bundle).

## The way of a message {#internals-overview.way}

```text
.ftl text ── Parser ── pieces ── join ── Entry, Expr     (syntax.mete)
                                            │
                                         Bundle          (bundle.mete)
                                            │
arguments ── Scope ── Value ── written ── text
                        │         │
                     plural    number, date              (intl.mete)
```

Nothing is compiled in between: `format` walks over the `Expr`s that the parser
made.

## The files {#internals-overview.files}

| File | Holds | Page |
|---|---|---|
| `lib.mete` | what the package gives: names of the items below | |
| `syntax.mete` | `parse`, `Resource`, `Entry`, `Expr`; the parser | [parser](#internals-parser), [patterns](#internals-patterns) |
| `bundle.mete` | `Bundle`, `Arg`; formatting, the two functions | [resolver](#internals-resolver) |
| `intl.mete` | `Locale`, its rules, the data of six languages | [numbers](#internals-numbers), [languages](#internals-languages) |
| `testdata/` | messages for the tests | [testing](#internals-testing.data) |
| `tests/tool.mete` | the package on files: time, fuzz, check | [testing](#internals-testing.tool) |

`syntax.mete` and `intl.mete` do not know each other, and each can be used
without the other.

## Three rules {#internals-overview.rules}

- **No panic, whatever is given.** A file is by a translator, an argument by a
  user. Every index has been compared before, every number that goes into a
  length is limited.
- **There is a text always.** A mistake costs the piece it is in, not the
  message; `errors` tells it.
- **The work is bounded.** Reading grows as the file does; formatting has
  [limits](#fluent-limits.limits).

## Words used in the code {#internals-overview.names}

| In the code | Means |
|---|---|
| entry | a message or a term |
| piece | a part of a pattern before its indent is known |
| junk | the lines passed over after a mistake |
| given | what a term got in its parentheses |
| shown | an id with its attribute, as errors name it |
| whole, frac | the digits before and after the point, as text |
