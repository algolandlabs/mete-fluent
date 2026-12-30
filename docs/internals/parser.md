# The parser {#internals-parser}

Level: advanced. Read first: [how it is built](#internals-overview), [the syntax](#fluent-syntax).

`Parser` in `syntax.mete` goes over the bytes once, with a function for each
rule of the grammar. All the characters the grammar names are ASCII, and in
UTF-8 no byte of another character looks like one, so it never needs to know
where characters begin: it cuts the text only beside ASCII.

## Mistakes {#internals-parser.mistakes}

A rule that does not find what it needs returns the error `Wrong.At(why)`, and
`try` carries it up to `parse`. There the parser goes back to the start of the
entry and calls `skip_junk`, which passes that line and those after it, to
one that begins with a letter, `-` or `#`. It goes back because the mistake
may be told far away: a brace that is not closed is noticed some messages
later, and those messages are good.

A line is so read again at most once for each entry that ran into it, and an
entry can run on only through lines that are indented, blank or inside its
braces.

An attribute is different. The specification has the entry end before it and
the attribute alone be junk, so `entry` returns what it has and leaves the
reason in `bad`.

## Lines {#internals-parser.lines}

`line_of` counts line breaks from the last place it was asked about. Mistakes
are asked about in the order of the file, so all the counting together is one
walk over it, however many there are.

## Placeables {#internals-parser.placeables}

`placeable` reads an expression, then looks for `->`. What may stand on either
side is not in the grammar's shape but in its list of what is valid;
`may_select` and `is_term_attribute` are that list.

`deep` counts the placeables that are open. Without it a file of `{` would
use up the stack: each is some calls inside one another. The count begins
anew with each entry, since a mistake leaves it as it was.

## Calls {#internals-parser.calls}

`F (…)`: blanks may stand before the parenthesis. `at_args` looks past them
without moving, for `F` alone is a message.

A named argument begins as a message does. `call_args` reads an expression,
and if `:` follows, `named` takes the message's id for the name.
