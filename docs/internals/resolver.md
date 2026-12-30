# Formatting a message {#internals-resolver}

Level: advanced. Read first: [how it is built](#internals-overview), [`Bundle`](#fluent-bundle).

## Values {#internals-resolver.values}

An expression gives a `Value`, not a text, because a number must stay one for
whoever selects by it:

| `Value` | Holds |
|---|---|
| `Str(s)` | a text |
| `Num(n, min, max, grouping)` | a number and how it is to be written |
| `Date(t, date, clock)` | a date and its two styles |
| `None(text)` | what was not found, and what to show in braces |

`NUMBER()` and `DATETIME()` change only how a value is to be written. `written`
makes the text at the end, once.

`pattern` gives the value of a pattern: with one expression that value itself,
with more their texts in one `Str`.

## Scope {#internals-resolver.scope}

`Scope` is made for each call of `format`:

| Field | Holds |
|---|---|
| `args` | what the program gave |
| `given`, `term` | what a term was given, and whether we are in one |
| `inside` | the messages we are in, from the first |
| `places` | how many placeables there have been |
| `errors` | the lines for the caller |

A term changes `given` for the time of its pattern and puts the old one back.
Its arguments are literals, so they need nothing of the scope around them.

## How it stops {#internals-resolver.stop}

Three things could go on without end.

- **A circle.** `message` looks for itself in `inside`. A message may be used
  twice in a row, only not inside itself.
- **A chain.** 100 messages in one another are the most, for the stack's sake.
- **Growth.** Two references in each of forty messages make 2^40 texts, with no
  circle and a chain of 40. So `places` counts every placeable of the whole
  call, and past 1,000 each gives `{???}` at once, without looking further.

Without the third a file of a few lines could hold a program for hours.

## Plural categories {#internals-resolver.plural}

`matches` asks `Locale.plural` with the number's own `min` and `max`: the
category is that of the number as it will be written.
