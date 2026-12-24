# bloodwatch

Keeps every new issue of a GitHub repository as a file. Written in [Baal](https://docs.baal.ing).

```sh
summon build bloodwatch --release
target/release/bloodwatch --repo owner/name --label bug --every 10m
```

Issues land in `issues/NUMBER.md`, one line each in `issues/new.txt`. `--help` has the rest,
and `sh start.sh --repo owner/name` leaves it running in the background.

It asks GitHub through [`gh`](https://cli.github.com), signed in. Baal is in private beta, so
until it opens up this is mostly here to read.

## Stats

| | |
|---|---|
| Source | 201 lines of Baal, plus 5 tests |
| Binary | 284 KB, static: no libc, nothing to install beside it |
| Release build | 2.4 s from nothing |
| A page of 100 issues (707 KB of JSON) | read into structs in 28 ms |
| Memory | 14.3 MB at its peak, on the list of things to shrink |

Linux x86-64, on a Ryzen 9 9950X3D with other work running.

MIT or Apache-2.0, as you choose.
