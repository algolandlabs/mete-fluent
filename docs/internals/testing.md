# Testing {#internals-testing}

Level: advanced. Read first: [how it is built](#internals-overview).

```sh
mete test                                      # all tests, under a second
mete fmt --check .
mete doc --check docs
TMPDIR=$PWD/tests/docs mete doc --test docs    # the programs in these pages
mete doc --undocumented .                      # every pub item has a comment
```

A mistake that is mended gets a test that failed before.

## The data {#internals-testing.data}

| In `testdata/` | Is |
|---|---|
| `*.ftl` | small files for the tests of `bundle.mete` |
| `en`, `uz`, `tr`, `kk`, `ky`, `az`, `tk`, `kaa` `.ftl` | the same messages in each language; `kk` is Kazakh, `ky` Kyrgyz, `tk` Turkmen, `kaa` Karakalpak |
| `spec/*.ftl` | the files of the Fluent specification's own tests, as they are |
| `spec/expected.txt` | what the specification says is in them |
| `intl.txt` | what `Intl` of Node writes: [its lines](#internals-languages.tests) |

`spec/expected.txt` is made from the `.json` files beside the specification's
tests:

```text
file <tab> name <tab> how many junk entries
entry <tab> id <tab> how many attributes
text <tab> attribute, or nothing for the value <tab> text
```

A `text` line is there for patterns of text and strings only, with `\n`, `\r`,
`\t` and `\\` for those characters. The test writes the same lines from what
`parse` gives and compares.

`spec` has files with `\r\n`, with a lone `\r`, and without a line break at the
end; an editor or git that changes line ends breaks the test.
`.gitattributes` keeps git from it.

## The tool {#internals-testing.tool}

`tests/tool.mete`, from the package's root:

```sh
mete run --release tests/tool.mete -- fuzz 1 testdata/*.ftl testdata/spec/*.ftl
mete run --release tests/tool.mete -- time FILE...
mete run --release tests/tool.mete -- check FILE...
```

`fuzz` cuts pieces of the files, mixes them, changes a character here and
there, reads the result and formats all that is in it, 20,000 times. A panic
is what it looks for. The number is the seed: give another one after a change
to the parser. It takes some seconds.

`time` reads and formats each file 200 times. Compare before and after a change
on the same files.

`check` prints the mistakes of files, and ends with 1 when there are any.
