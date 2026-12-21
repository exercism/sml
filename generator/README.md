# Test generator

`bin/generate-tests` writes a practice exercise's `test.sml` from the exercise's canonical data in [problem-specifications][problem-specifications] and a [Jinja2][jinja] template, `.meta/template.j2`.

For each exercise it:

1. reads `exercises/<slug>/canonical-data.json` from problem-specifications
2. keeps the cases that `.meta/tests.toml` includes (cases marked `include = false`, or missing from `tests.toml`, are left out)
3. appends any track-specific cases from `.meta/additional-test-cases.json`
4. renders `.meta/template.j2`, tidies the whitespace, and writes the test file named in `.meta/config.json`

## Running it

```shell
pip install -r generator/requirements.txt
bin/generate-tests              # every exercise with a template
bin/generate-tests leap sieve   # just these
bin/generate-tests --check      # exit non-zero, with a diff, if a test file is out of date
```

The generator works offline.
problem-specifications is looked for at `--spec-path`, then `$PROBLEM_SPECIFICATIONS`, then configlet's cache (`bin/configlet info -o -v d` shows where that is).
Any `bin/configlet sync` run fills and updates the cache, so the usual flow to refresh an exercise is:

```shell
bin/configlet sync --tests --update --exercise leap
bin/generate-tests leap
bin/test leap
```

## Writing a template

Templates are meant to be read and copied.
A typical one:

```jinja
{% import "macros.j2" as m with context %}
{% call(case) m.suite() %}
{{ m.expect(case, "isArmstrongNumber " ~ case.input.number | sml) }}
{% endcall %}
```

The body of `m.suite` is rendered once for each case and produces one test.
The groups of the canonical data become nested `describe` lists.
`m.suite` adds the indentation and the commas between tests, so a template never deals with either.

A test that needs more than one line uses `m.test`, with its body written from the left margin:

```jinja
{% call m.test(case) %}
let
  val preorder = {{ case.input.preorder | sml }}
  val inorder = {{ case.input.inorder | sml }}
in
  {{ m.check(case, "treeFromTraversals (preorder, inorder)") }}
end
{% endcall %}
```

Blocks are trimmed (`trim_blocks`, `lstrip_blocks`), trailing whitespace is removed, and runs of blank lines are collapsed to one, so spacing in a template needn't be exact.
An undefined variable is an error, not empty text.

### Variables

| Name   | Value                                                                        |
| ------ | ---------------------------------------------------------------------------- |
| `slug` | the exercise slug                                                            |
| `tree` | the included cases, nested in groups as in the canonical data; `m.suite` walks it |

Each case has the canonical fields (`description`, `property`, `input`, `expected`, …) and:

| Field      | Value                                                                  |
| ---------- | ---------------------------------------------------------------------- |
| `is_error` | whether `expected` is `{"error": ...}` (also the test `case is error`) |
| `error`    | the error message, or `None`                                           |

### Filters

| Filter      | Renders                                                                              |
| ----------- | ------------------------------------------------------------------------------------ |
| `sml`       | a boolean, number (negatives with `~`), string, or list of these, as an SML literal  |
| `sml_str`   | a string literal, with escapes                                                       |
| `sml_tuple` | a list as a tuple: `[1, 2]` → `(1, 2)`                                               |
| `sml_text`  | a list of lines as one string, joined with `\n`, a line of source per line of text    |
| `camel`     | `some-name` or `some_name` → `someName`                                              |

`null` and objects have no single SML form (an option, a record, a datatype, …), so `sml` rejects them and the template spells them out.

### Macros

`macros.j2` (in this directory) holds the shared macros.

| Macro                                         | Emits                                                                                   |
| --------------------------------------------- | --------------------------------------------------------------------------------------- |
| `{% call(case) m.suite() %}…{% endcall %}`    | the whole file: the `use` lines, the suite with the body once per case, and `Test.run`   |
| `{% call m.test(case) %}…{% endcall %}`       | a test named after `case.description`, around an expression that yields an expectation  |
| `m.check(case, actual)`                       | the expectation that `actual` equals `case.expected \| sml`, or raises `Fail` with the case's error |
| `m.check(case, actual, expected)`             | the same, with an expected value rendered by the template                               |
| `m.expect(case, actual)`                      | a test that is just `m.check`; takes `expected` too                                     |

A boolean `case.expected` is checked with `Expect.truthy` or `Expect.falsy`.
An expected value passed by the template is used as written, so give it its own parentheses when it needs them, as in `"(SOME 3)"`.

## Track-specific cases

Cases that aren't in the canonical data go in `.meta/additional-test-cases.json`, in the canonical format: a list of cases, each with `description`, `property`, `input` and `expected`, and optionally nested in groups.
A `uuid` is not needed.
They are rendered by the same template, after the canonical cases.

[problem-specifications]: https://github.com/exercism/problem-specifications
[jinja]: https://jinja.palletsprojects.com/en/stable/templates/
