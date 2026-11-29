# satisfies-labs/homebrew-tap

Homebrew formulae for [satisfies-labs](https://github.com/satisfies-labs) tools.

```sh
brew install satisfies-labs/tap/tuiaux
```

| Formula | What it is |
| --- | --- |
| [`tuiaux`](https://github.com/satisfies-labs/tuiaux) | Your CI pipelines, live in your terminal: GitHub Actions and GitLab CI in one TUI. [Docs](https://satisfies-labs.github.io/tuiaux-docs/) |

macOS and Linux, on arm64 and x64. The formula installs the prebuilt binary of each release.

## How it stays up to date

`scripts/update-formula.sh [tag]` writes `Formula/tuiaux.rb` from the checksums a tuiaux release publishes.
The `update` workflow runs it every day and on demand (Actions → update → Run workflow), and commits
`feat(tuiaux): update to <version>` when a new release is out. The `test` workflow audits, installs and
tests the formula on macOS and Linux.

## License

[MIT](LICENSE)
