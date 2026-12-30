# Dates and times as text {#intl-dates}

Level: beginner. Read first: [`Locale`](#intl-locale).

```text
locale.date(d: time.Date, s: Style = Style.Medium) -> str
locale.time(hour: i64, minute: i64, second: i64 = 0, s: Style = Style.Short) -> str
locale.date_time(t: time.DateTime, date: Style = Style.Medium, clock: Style = Style.Short) -> str
```

`Style` is `Full`, `Long`, `Medium`, `Short`, or `None`, which writes nothing:
with `clock: Style.None`, `date_time` is the date alone.

## The styles {#intl-dates.styles}

| | Full | Long | Medium | Short |
|---|---|---|---|---|
| en | `Friday, December 4, 2026` | `December 4, 2026` | `Dec 4, 2026` | `12/4/26` |
| uz | `juma, 4-dekabr, 2026` | `4-dekabr, 2026` | `4-dek, 2026` | `04/12/26` |
| tr | `4 Aralık 2026 Cuma` | `4 Aralık 2026` | `4 Ara 2026` | `4.12.2026` |
| kk | `2026 ж. 4 желтоқсан, жұма` | `2026 ж. 4 желтоқсан` | `2026 ж. 04 жел.` | `04.12.26` |
| ky | `2026-ж., 4-декабрь, жума` | `2026-ж., 4-декабрь` | `2026-ж., 4-дек.` | `4/12/26` |
| az | `4 dekabr 2026, cümə` | `4 dekabr 2026` | `4 dek 2026` | `04.12.26` |
| tk | `4 dekabr 2026 anna` | `4 dekabr 2026` | `4 dek 2026` | `04.12.2026` |
| kaa | `juma, 4-dekabr, 2026` | `4-dekabr, 2026` | `4-dek, 2026` | `04/12/26` |
| de | `Freitag, 4. Dezember 2026` | `4. Dezember 2026` | `04.12.2026` | `04.12.26` |
| ar | `الجمعة، ٤ ديسمبر ٢٠٢٦` | `٤ ديسمبر ٢٠٢٦` | `٠٤‏/١٢‏/٢٠٢٦` | `٤‏/١٢‏/٢٠٢٦` |

A time has two forms: Short without seconds, and one with them for the other
three styles. CLDR's Full and Long times name the zone, which is not known
here.

```mete
const intl := @import("fluent").intl
const time := @import("std").time

fn main() -> ! {
	let t := try time.DateTime.new(2026, 12, 4, 15, 7, 9)
	let en := intl.locale("en")
	print(en.date(t.date()))                                         // Dec 4, 2026
	print(en.time(15, 7))                                            // 3:07 PM
	print(en.time(15, 7, second: 9, s: intl.Style.Medium))           // 3:07:09 PM
	print(en.date_time(t))                                           // Dec 4, 2026, 3:07 PM
	print(en.date_time(t, date: intl.Style.Long))                    // December 4, 2026 at 3:07 PM
	print(intl.locale("uz").date_time(t, date: intl.Style.Short))    // 04/12/26, 15:07
}
```

## Patterns {#intl-dates.patterns}

`dates` holds four patterns, Full to Short, and `times` two, with seconds and
without. They are CLDR's; put your own there to have another form:

| Letters | Give |
|---|---|
| `y`, `yy` | the year; its last two digits |
| `M`, `MM`, `MMM`, `MMMM` | the month: a number, in two digits, `months_short`, `months_in_date` |
| `LLLL` | the month from `months` |
| `d`, `dd` | the day |
| `E`, `EEEE` | the weekday: short (one to three letters are the same), whole |
| `H`, `HH` | the hour, 0 to 23 |
| `h`, `hh` | the hour, 1 to 12 |
| `mm`, `ss`, `a` | minutes, seconds, `am` or `pm` |
| `'text'` | the text itself |

Another letter gives nothing; other characters are themselves.

```mete
const intl := @import("fluent").intl
const time := @import("std").time

fn main() -> ! {
	let mut l := intl.locale("en")
	l.dates[3] = "y-MM-dd"
	l.times = [..]["HH:mm:ss", "HH:mm"]
	let t := try time.DateTime.new(2026, 12, 4, 15, 7, 0)
	print(l.date_time(t, date: intl.Style.Short))    // 2026-12-04, 15:07
}
```

## At the ends {#intl-dates.ends}

- `time` writes the numbers it is given: 24 is `24:00`. It does not check them.
- The calendar is the Gregorian one, in Arabic too.
- There are no zones: turn a moment into the user's clock first.
