# tsv2table

Paste text tables into Slack as **real tables**.

Slack turns a paste into a table only when the clipboard holds an HTML
`<table>`, which is what Google Sheets, Excel and Numbers give it. Text copied
from a terminal, Claude Code, a log or a chat is plain text, so Slack pastes it
as a blob of tabs or box lines.

`tsv2table` reads the table text on your clipboard, parses it, and puts it back
as an HTML table plus a clean tab-separated copy. Then you paste into Slack and
get a table. Works the same for Google Docs, Notion, Mail and anything else that
accepts pasted HTML tables.

macOS only, with no dependencies (it's a JavaScript for Automation script run by
the built-in `osascript`).

## Install

```sh
git clone git@github.com:Tap-Mobile/tsv2csv.git
cd tsv2csv
./install.sh            # installs to ~/.local/bin
./install.sh /usr/local/bin   # or any folder on your PATH
```

## Use

1. Copy the table text.
2. Run `tsv2table`.
3. Paste into Slack.

```
$ tsv2table
Table ready: 6 rows × 4 columns. Paste into Slack.
```

Tip: bind it to a keyboard shortcut with a Shortcuts.app "Run Shell Script"
action (`~/.local/bin/tsv2table`) so you never leave Slack.

### Options

| Command | What it does |
|---|---|
| `tsv2table` | Clipboard → clipboard |
| `tsv2table FILE` | Read `FILE` instead of the clipboard (`-` reads stdin), result goes to the clipboard |
| `tsv2table --print [FILE]` | Print the parsed table as TSV; clipboard untouched |
| `tsv2table --html [FILE]` | Print the HTML table; clipboard untouched |

## Supported input

**Tab-separated** (from terminals, spreadsheets exported as text). Rows with
missing trailing cells are padded so every row has the same width.

```
Worker	Measure	Before	After
worker-a	jobs done	158	159
	errors	0	0
```

**Box-drawing tables** (Claude Code, `rich`, `tabulate`, etc.). Cells that wrap
onto several lines are joined back into one cell.

```
┌──────────┬──────────────┐
│ Worker   │ Note         │
├──────────┼──────────────┤
│ worker-a │ p50 lower    │
│          │ because mix  │
└──────────┴──────────────┘
```

**Markdown tables.** `**bold**` and `` `code` `` markers are stripped.

```
| Worker | Jobs | Change |
|--------|-----:|--------|
| worker-a | 158 | same |
```

**ASCII / MySQL-style tables.**

```
+----------+------+
| name     | jobs |
+----------+------+
| worker-a |  158 |
+----------+------+
```

The first row is always treated as the header.

## How wrapped rows are detected

In box and ASCII tables, lines between two border lines are grouped. If the
table has a border between **every** row (as Claude Code draws them), each
group is one row and its lines are merged cell by cell. If borders appear only
around the header (markdown, MySQL), every body line is its own row.

## Tests

```sh
test/run.sh
```

Runs each `test/cases/*.txt` through `tsv2table --print` (and `--html` where an
`.expected.html` exists) and diffs against the expected output. It never touches
the clipboard. To add a case, drop in `name.txt`, check
`./tsv2table --print test/cases/name.txt` looks right, and save that as
`name.expected.tsv`.
