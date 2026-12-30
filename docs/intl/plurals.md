# Plural categories {#intl-plurals}

Level: intermediate. Read first: [counts](#howto-plurals), [`Locale`](#intl-locale).

```text
locale.plural(n: f64, min: i64 = 0, max: i64 = 3) -> Plural
```

The category of `n` as `number(n, min, max)` writes it, by CLDR's cardinal
rules: `Zero`, `One`, `Two`, `Few`, `Many` or `Other`. `Plural.name()` is the
word that stands in a `.ftl` file; `Plural.at()` its place, 0 to 5.

## The rules {#intl-plurals.rules}

| Language | One | Few | Many | Other |
|---|---|---|---|---|
| en, de | 1 | | | the rest, 1.0 too |
| uz, tr, kk, ky, az, tk, kaa | 1, 1.0 | | | the rest |
| ar | 1 | the last two digits are 3 to 10 | the last two are 11 to 99 | the rest: 100, 101, 102, fractions |

Arabic has `Zero` for 0 and `Two` for 2 as well. A negative number has the
category of the positive one. What is not a number, and the infinities, are
`Other`.

## Digits after the point {#intl-plurals.digits}

English says "1 point" and "1.0 points", so the digits that are shown count.
Give `plural` what you give `number`:

```mete
const intl := @import("fluent").intl

fn main() {
	let en := intl.locale("en")
	print("{en.number(1.0)} {en.plural(1.0).name()}")                    // 1 one
	print("{en.number(1.0, min: 1)} {en.plural(1.0, min: 1).name()}")    // 1.0 other
	let ar := intl.locale("ar")
	for n in [1.0, 2.0, 3.0, 12.0, 100.0] {
		print(ar.plural(n).name())
	}
	// one
	// two
	// few
	// many
	// other
}
```

Rounding comes first: 0.9996 with three digits is written `1`, and is `one`.

## Not here {#intl-plurals.not}

Ordinal numbers (1st, 2nd), ranges (1–3).
