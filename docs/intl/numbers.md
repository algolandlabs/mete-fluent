# Numbers as text {#intl-numbers}

Level: beginner. Read first: [`Locale`](#intl-locale).

```text
locale.number(n: f64, min: i64 = 0, max: i64 = 3, grouping: bool = true) -> str
```

| Parameter | Is |
|---|---|
| `min` | digits after the point that are always there |
| `max` | the most of them; the rest is rounded |
| `grouping` | whether thousands are set apart |

```mete
const intl := @import("fluent").intl

fn main() {
	let en := intl.locale("en")
	print(en.number(1234567.891))                 // 1,234,567.891
	print(en.number(1234.5, min: 2, max: 2))      // 1,234.50
	print(en.number(2026.0, grouping: false))     // 2026
	print(en.number(-0.5))                        // -0.5
	print(intl.locale("de").number(1234.5))       // 1.234,5
}
```

## Rounding {#intl-numbers.rounding}

A half goes away from zero: 2.5 is `3` and -2.5 is `-3` with no digits. What is
rounded is the number as it is written, not the binary number behind it, so
that 1.005 with two digits is `1.01`, though the `f64` is a little less. This is
what `Intl.NumberFormat` does.

```mete
const intl := @import("fluent").intl

fn main() {
	let en := intl.locale("en")
	print(en.number(1.005, max: 2))         // 1.01
	print(en.number(2.5, max: 0))           // 3
	print(en.number(999999.9995))           // 1,000,000
	print(en.number(1e21))                  // 1,000,000,000,000,000,000,000
}
```

## At the ends {#intl-numbers.ends}

- `min` and `max` below 0 are 0, above 100 are 100 (`intl.MOST`); a `max` below
  `min` is `min`.
- What rounds to nothing has no minus: -0.0004 is `0`.
- Not a number is `NaN`, the infinities are `∞` and `-∞`, in every language.
- Zeros stand for digits that an `f64` does not hold: 1e21 has 21 of them.
- Uzbek, Kazakh, Kyrgyz, Turkmen and Karakalpak set thousands apart by a
  no-break space (U+00A0). A test that compares with an ordinary space fails.
- In Arabic a mark (U+061C) stands before the minus, so that it stays at the
  number's side in a line from the right.

## Not here {#intl-numbers.not}

Percent, currencies, units, `12K`, significant digits, groups other than
three digits.
