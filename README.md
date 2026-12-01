# solarhell/homebrew-tap

[![CI](https://github.com/solarhell/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/solarhell/homebrew-tap/actions/workflows/ci.yml)
[![Sync go2shell](https://github.com/solarhell/homebrew-tap/actions/workflows/sync-go2shell.yml/badge.svg)](https://github.com/solarhell/homebrew-tap/actions/workflows/sync-go2shell.yml)

Homebrew tap for [solarhell](https://github.com/solarhell) projects.

## Usage

```sh
brew tap solarhell/tap
```

## Casks

### solarhell-go2shell

Open terminal from Finder — [solarhell/go2shell](https://github.com/solarhell/go2shell)

```sh
brew trust --cask solarhell/tap/solarhell-go2shell
brew install --cask solarhell/tap/solarhell-go2shell
```

The cask token carries a `solarhell-` prefix because `homebrew/cask` ships an
unrelated cask named `go2shell`, and Homebrew requires cask tokens to be
globally unique.

#### Migrating from the old token

Installations made before the rename are mapped through `cask_renames.json`.
Trust entries, however, are stored per token and are *not* carried over, so
trust the new token before migrating:

```sh
brew trust --cask solarhell/tap/solarhell-go2shell
brew migrate --cask solarhell/tap/go2shell
```

## Development

The cask files in `Casks/` are the source of truth. The
[`Sync go2shell`](.github/workflows/sync-go2shell.yml) workflow runs hourly,
picks up the latest [solarhell/go2shell](https://github.com/solarhell/go2shell/releases)
release and rewrites only the `version` and `sha256` stanzas — anything else you
edit here is preserved. It runs the same checks as CI before pushing, and needs
no stored credentials: public releases are read anonymously and the commit is
pushed with this repository's own `GITHUB_TOKEN`.

To sync right after a release instead of waiting for the next run, click the
**Sync go2shell** badge above and use **Run workflow** (repository write access
required), or run:

```sh
gh workflow run sync-go2shell.yml -R solarhell/homebrew-tap
```

Add `-f force=true` to run the full update path (Homebrew setup, checks and a
push dry-run) even when the cask is already current — useful for verifying the
workflow itself.

GitHub automatically disables scheduled workflows in public repositories after
60 days without repository activity. Each run calls the workflow's `enable`
endpoint to keep the schedule alive. If it does get disabled anyway, GitHub sends
an email; re-enable it from the Actions page (**Enable workflow**) or with:

```sh
gh workflow enable sync-go2shell.yml -R solarhell/homebrew-tap
```

Manual runs keep working while the schedule is disabled.

Every push and pull request runs `brew style`, `brew audit` (both architectures),
and a consistency check on `cask_renames.json`. To run the same checks locally:

```sh
brew style solarhell/tap
brew audit --cask --tap solarhell/tap --arch=arm
brew audit --cask --tap solarhell/tap --arch=intel
python3 .github/scripts/validate_renames.py
```

## License

[MIT](LICENSE)
