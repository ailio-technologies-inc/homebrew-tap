# homebrew-tap

Homebrew formulas and casks for Ailio's software.

## AgentFerry

```sh
brew install ailio-technologies-inc/tap/agentferry
brew services start agentferry
```

The formula installs AgentFerry's signed release binary on macOS and Linux, on Apple Silicon/ARM and Intel/x86_64.
Homebrew runs the daemon with self-updates disabled; use `brew upgrade agentferry` to update it.

## gitgate

```sh
brew install ailio-technologies-inc/tap/gitgate
```

The formula installs gitgate's signed release binary on macOS and Linux, Apple Silicon/ARM and Intel/x86_64. It reads a
`.env` from its working directory; for `brew services start gitgate`, put it in `$(brew --prefix)/etc/gitgate`.

## Keeping the formulas current

`.github/workflows/bump-formulas.yml` runs hourly (and on demand): `scripts/bump-formula.py` reads the latest release of
gitgate and agentferry, checks its `SHA256SUMS` against the project's minisign key, and commits the new urls and sha256s.

## Apps

```sh
brew install --cask ailio-technologies-inc/tap/tailfuse ailio-technologies-inc/tap/dagpeek
```
