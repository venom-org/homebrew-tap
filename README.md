# Venom Homebrew tap

[Homebrew](https://brew.sh) formulae for the Venom tools. They install the prebuilt binaries
published on each tool's GitHub releases, on macOS and on Linux.

```sh
brew install venom-org/tap/<tool>
```

Or tap once and use the short names:

```sh
brew tap venom-org/tap
brew install <tool>
```

`brew upgrade` picks up new releases. The formulae live in [`Formula/`](Formula/).

## Formulae

| Formula | What it is | Platforms |
|---|---|---|
| [`venom-org/tap/venomx`](Formula/venomx.rb) | [venomx](https://github.com/venom-org/venomx), a terminal multiplexer for humans and agents | macOS arm64, Linux x86_64 |

On a platform with no prebuilt binary, `brew install` stops with an architecture error before
downloading anything.

## Updating a formula

After a tool's release, run the `Update formula` workflow by hand:

```sh
gh workflow run update.yml --repo venom-org/homebrew-tap -f tool=<tool>                    # the release marked latest
gh workflow run update.yml --repo venom-org/homebrew-tap -f tool=<tool> -f version=<x.y.z> # a given release
```

It points `Formula/<tool>.rb` at that release (version, asset URLs and the checksums from the
release's `sha256sums.txt`), then opens a pull request and merges it. If the formula is already
at that release, it changes nothing. A new tool is added to the workflow's `tool` options when
its formula lands.

## License

MIT, see [LICENSE](LICENSE). Each tool has its own license in its own repository.
