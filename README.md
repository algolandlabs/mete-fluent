# mete-fluent

Messages in many languages for any Mete program: [Project
Fluent](https://projectfluent.org)'s `.ftl` files read and formatted, and
what a language does with numbers, dates and counts. Only std is used.

```mete
const fluent := @import("fluent")

let mut b := fluent.Bundle.new("uz")
b.add(fluent.parse("files = \{ $n } ta fayl"))
let mut errors: [..]str
b.format("files", {"n": fluent.Arg.Num(3.0)}, errors)     // "3 ta fayl"
```

- Messages, terms, attributes, select expressions by a string, a number or
  its plural category, `NUMBER()` and `DATETIME()`. A wrong entry is
  reported with its line and skipped.
- `intl`: plurals, numbers, dates and relative times for en, uz, tr,
  de and ar.

