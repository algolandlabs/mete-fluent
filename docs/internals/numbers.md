# How a number is rounded {#internals-numbers}

Level: advanced. Read first: [numbers as text](#intl-numbers).

`digits_of` in `intl.mete` gives the digits before and after the point, as two
texts; `number` puts the separators and the language's digits in, and `plural`
reads the category from them.

## From the shortest text {#internals-numbers.shortest}

The `f64` nearest to 1.005 is 1.00499999999999989…. Rounded as it is, it would
give 1.00, and users would call that wrong. ECMA-402 rounds what the program
means: the shortest decimal that names the same `f64`. Mete writes just that
when it makes a text of an `f64`, so `shortest` takes the digits from there and
the place of the point from the point and the exponent:

| `n` | Text | Digits | Before the point |
|---|---|---|---|
| 1234.5 | `1234.5` | `12345` | 4 |
| 0.05 | `0.05` | `005` | 1 |
| 1e21 | `1e21` | `1` | 22 |
| 5e-7 | `5e-7` | `5` | -6 |

No arithmetic with the `f64` follows, and so no number is too large: digits
that are not there are zeros.

## Rounding {#internals-numbers.round}

`digits_of` copies the digits up to the last one that is kept. When the next
is 5 or more, one is added to the last, and a 9 becomes 0 and passes it on; if
all were 9, a 1 is put in front. The first digit dropped decides alone: a
half goes away from zero.

Then zeros at the end are left out, down to `min`.

## Checked against Intl {#internals-numbers.checked}

`testdata/intl.txt` has numbers with their texts and categories as
`Intl.NumberFormat` and `Intl.PluralRules` of Node give them, with rounding
that carries, very large and very small ones among them.
