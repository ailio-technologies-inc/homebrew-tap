# homebrew-tap

Homebrew formulas and casks for Ailio's software.

## gitgate

```sh
brew install ailio-technologies-inc/tap/gitgate
```

The formula installs gitgate's signed release binary on macOS and Linux, Apple Silicon/ARM and Intel/x86_64. It reads a
`.env` from its working directory; for `brew services start gitgate`, put it in `$(brew --prefix)/etc/gitgate`.

## Keeping the formulas current

`.github/workflows/bump-formulas.yml` runs hourly (and on demand): `scripts/bump-formula.py` reads the latest release of
gitgate, checks its `SHA256SUMS` against the project's minisign key, and commits the new urls and sha256s.

## Apps

```sh
brew install --cask ailio-technologies-inc/tap/tailfuse ailio-technologies-inc/tap/sudo-unlock
```

`sudo-unlock` is a menu bar app and CLI that keeps sudo open for a chosen time with Touch ID; run `sudo-unlock setup` once
after installing. Both casks are signed, notarized and bumped by their release jobs on Ailio's cluster.
