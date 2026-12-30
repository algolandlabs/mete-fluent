# Mistakes and what is shown {#fluent-errors}

Level: beginner. Read first: [the guide](#fluent).

There are two places with mistakes, and neither stops a program:
`Resource.errors` for the files, and the list given to `format` for a message.
The lines are for a person. Do not compare them in a program; their words may
change.

## While a message is formatted {#fluent-errors.format}

| Shown | Line in `errors` | Why |
|---|---|---|
| `{id}` | `no message id` | nothing has this id: the program's or a reference's |
| `{id.attr}` | `no attribute id.attr` | the message has no such attribute |
| `{id}` | `id has no value` | it has attributes alone |
| `{-id}` | `no message -id` | there is no such term |
| `{$name}` | `no variable $name` | the program did not give it |
| `{$name}` | nothing | in a term, which was not given it |
| `{NAME()}` | `no function NAME()` | there are only `NUMBER` and `DATETIME` |
| `{NUMBER()}`, `{DATETIME()}` | `… takes one argument`, `… of …` | none or two arguments, or one it cannot take |
| `{NUMBER($name)}` | that of what is missing | its argument is missing |
| the text without the option | `NUMBER() has no option x`, `x is 0 to 100, not 500` | an option that is wrong |
| `{???}` | `id refers to itself` | a message that comes back to itself |
| `{???}` | `messages refer to each other more than 100 deep` | [a limit](#fluent-limits.limits) |
| `{???}` | `more than 1000 placeables in a message` | [a limit](#fluent-limits.limits) |

When what is selected by is missing, the default variant is taken and the
line is there.

## In a file {#fluent-errors.parse}

Each begins with `line N: `.

| Line | What was read |
|---|---|
| `expected a name` | a line that begins with `-` and no letter after it; `$` or `.` without a name; something in braces that is no expression |
| `expected = after id` | a line that is no entry, often one of a text that is not indented |
| `id has no value` | `id =` and nothing after it |
| `the term -id has no value` | a term needs one, attributes are not enough |
| `the attribute .name has no value` | `.name =` and nothing |
| `an unmatched }` | `}` in text; write `{ "}" }` |
| `expected }` | a placeable that is not closed, or with something more in it |
| `expected a space after #` | `#text` |
| `a select has no default variant (*[…])` | no variant with `*` |
| `more than one default variant` | two with `*` |
| `a select has no variants` | `->` and none |
| `expected a line break before a variant` | a variant on the line of `->` |
| `expected a line break before }` | `->` and `}` on one line |
| `expected [ after *`, `expected ] after [key` | a key that is not whole |
| `the variant [key] has no value` | nothing after `]` |
| `the message id cannot be selected by`, `the term -id cannot be selected by, only an attribute of it`, `a placeable cannot be selected by` | what stands before `->` |
| `an attribute of a term can only be selected by` | `{ -id.attr }` |
| `a function's name is in capitals: name` | `name(…)` |
| `expected , or ) in a call` | |
| `an argument without a name after one with a name` | `F(x: 1, $y)` |
| `the argument name is there twice` | `F(x: 1, x: 2)` |
| `the argument name is not a string or a number` | `F(x: $y)` |
| `expected a name before :` | `F($x: 1)` |
| `a string is not closed` | no `"` before the end of the line |
| `an unknown escape in a string` | a backslash before another letter than `u` and `U` |
| `expected 4 hexadecimal digits in a string's escape` | `\u12`; or 6, after `\U` |
| `expected a digit after 1.` | `1.` |
| `placeables more than 100 deep` | [a limit](#fluent-limits.limits) |

Often one mistake is meant and another line is told: after a `}` that is
missing, reading goes on into the next lines, and the message is reported
where it begins.
