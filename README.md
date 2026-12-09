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

## License

MIT, see [LICENSE](LICENSE). Each tool has its own license in its own repository.
