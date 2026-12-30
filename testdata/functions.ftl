price = { NUMBER($x, minimumFractionDigits: 2) }
raw = { NUMBER($x, useGrouping: "false") }
when = { DATETIME($t, dateStyle: "long") }
at = { DATETIME($t, dateStyle: "short", timeStyle: "short") }
