# Limits, speed, differences {#fluent-limits}

Level: intermediate. Read first: [`Bundle`](#fluent-bundle), [functions](#fluent-functions).

## Limits {#fluent-limits.limits}

They are there so that a file by a stranger cannot stop a program. No
message written for people comes near them.

| What | Most | Past it |
|---|---|---|
| placeables inside one another in a file | 100 | the entry is a mistake |
| placeables that one `format` works out, with those of all messages it refers to | 1,000 | `{???}` for each one more, one line in `errors` |
| messages that refer to one another in a chain | 100 | `{???}` |
| digits after the point | 100 | the option is left out |

A file may be of any length, and its time grows as its length does, with
mistakes in it or without.

The time and the size of one `format` are bounded by the 1,000 placeables, but
each may be as long as the texts and arguments are. If the messages come
from a stranger, limit the size of their file.

## Speed {#fluent-limits.speed}

One core of an Apple M2 Pro, a release build; a file of 1,000 messages, 78 KB, a
third of them with a select expression.

| | Time |
|---|---|
| read the file | 0.8 ms (about 100 MB in a second) |
| format one of its messages | 0.8 µs |

`mete run --release tests/tool.mete -- time FILE...` measures your own files.

## Differences from other implementations {#fluent-limits.differences}

The syntax is the specification's: its 39 files of tests give the same
entries, junk and texts. In formatting, Fluent leaves more open. Beside
`@fluent/bundle`, the JavaScript implementation:

| | Here | There |
|---|---|---|
| marks around placeables (U+2068, U+2069), for text in two directions | never | unless `useIsolating: false` |
| a number that rounds to nothing from below | `0` | `-0` |
| a missing message's attribute, `{ gone.title }` | `{gone.title}` | `{gone}` |
| most placeables | 1,000 for a whole `format`, `{???}` past them | 100, then an exception |
| functions of the program's own | no | yes |

If you mix a language written from the right with one written from the left,
put the marks around the argument yourself: `Arg.Str("\u{2068}{name}\u{2069}")`.

## Not here {#fluent-limits.not}

- [Options and functions](#fluent-functions.not) past the two tables.
- Choosing among a user's languages by the order they like them:
  [a dozen lines](#howto-language.fallback).
- Writing `.ftl` files.
