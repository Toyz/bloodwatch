# bloodwatch

Watches a GitHub repository's issues: says each new one and keeps it as a file, so there is
always something to read. Written in [Baal](https://docs.baal.ing), with nothing but its std:
the JSON is read by `std/Serial/Json` straight into structs, the command line by `std/Cli`.

```sh
summon build bloodwatch --release
target/release/bloodwatch --repo owner/name --label bug
```

Each issue is a file, `issues/NUMBER.md`, and a line in `issues/new.txt`, the oldest first.
The line is written last: a look cut short anywhere is made good by the next one. An issue is
kept as it was opened; edits, comments and closing are not followed, and pull requests are
passed over.

| Option | What it does |
|---|---|
| `-r`, `--repo` | the repository, `owner/name` |
| `-d`, `--dir` | where the issues are kept, `issues` without it |
| `-l`, `--label` | say only those with this label; all are kept |
| `-p`, `--pages` | the most pages of 100 a look reads, 5 without it |
| `-e`, `--every` | minutes from one look to the next, 10 without it |
| `-1`, `--once` | look once and end |

`sh start.sh --repo owner/name` builds it and leaves it running in the background.

It asks GitHub through [`gh`](https://cli.github.com), which must be signed in. That is one
struct, `Gh`, that claims the abstract system `Api`; one that speaks HTTPS itself takes its
place once the std has TLS. The tests use a third, which answers from memory: `summon test`.

What an issue says is somebody else's text. It is written to a file, and its title to the
terminal with every control character taken out. Nothing in it is ever run.

MIT or Apache-2.0, as you choose.
