# Patterns and their indent {#internals-patterns}

Level: advanced. Read first: [the parser](#internals-parser), [the syntax](#fluent-syntax.patterns).

The indent that the lines of a pattern share is known only at its end, but
the pattern is read from its beginning. So it is read into pieces first.

## Pieces {#internals-patterns.pieces}

| `Piece` | Is |
|---|---|
| `Text(s)` | the text up to a brace or the line's end |
| `Break` | a line end, `\n` or `\r\n` |
| `Indent(n)` | the `n` spaces that a line begins with |
| `Place(e)` | a placeable |

For

```text
a = One
      { $x } two

    three
```

they are `Text("One")`, `Break`, `Indent(6)`, `Place`, `Text(" two")`, `Break`,
`Break`, `Indent(4)`, `Text("three")`.

`goes_on` is asked at a line's end whether the pattern does. It passes blank
lines (with spaces in them or not) and looks at the first character of the
next line that has one. When the pattern ends there, the parser goes back to
the line's end, so that blank lines at a pattern's end are not of it.

## Joining {#internals-patterns.join}

`join` finds the least `Indent` and makes the `Expr`s:

- an `Indent` gives the spaces it has more than the least;
- a `Break` gives `\n`, but not before anything else was put: a value that
  begins below its `=` has no empty line first;
- texts that touch are one `Text`;
- spaces at the very end are cut, and only spaces: a no-break space or a tab
  stays.

In the example the least is 4, and the result is `Text("One\n  ")`, `$x`,
`Text(" two\n\nthree")`.

A blank line has no `Indent`, whatever spaces it holds: otherwise an empty line
would take the indent away from all.
