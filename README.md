# SiphAI-SOC Homebrew Tap

Official Homebrew tap for [SiphAI-SOC](https://github.com/SiphAI-SOC) CLI tools.

## Packages

| Formula | Description | Supported Platforms |
| --- | --- | --- |
| `atomic-installer` | Single-binary CLI for user-local PowerShell and Atomic Red Team setup (includes bash/zsh/fish completions) | macOS (arm64), Linux (x86_64, arm64) |
| `log-streamer` | Synthetic ECS log generator and Elastic Security detection rule seeder (includes `.env.example` in `pkgshare`) | macOS (arm64), Linux (x86_64, arm64) |
| `siphai-mcp` | MCP server exposing `siphai-core` SOC workflows (Python virtualenv; includes `.env.example` in `pkgshare`) | macOS, Linux (Homebrew `python@3.14`) |

## Installation

```sh
brew tap siphai-soc/tap
brew trust siphai-soc/tap # required on Homebrew 7+
brew install siphai-soc/tap/atomic-installer
brew install siphai-soc/tap/log-streamer
brew install siphai-soc/tap/siphai-mcp
```

Or install in a single command:

```sh
brew install siphai-soc/tap/atomic-installer siphai-soc/tap/log-streamer siphai-soc/tap/siphai-mcp
```

## Updating

```sh
brew update
brew upgrade atomic-installer log-streamer siphai-mcp
```

## Uninstalling

```sh
brew uninstall atomic-installer log-streamer siphai-mcp
brew untap siphai-soc/tap
```

## Post-Install Notes

- **`atomic-installer`**: Bash, Zsh, and Fish completions are installed automatically.
- **`log-streamer`**: A sample configuration file is installed at `$(brew --prefix)/share/log-streamer/.env.example`. Copy it to `.env` in your working directory before running `log-streamer`.
- **`siphai-mcp`**: A sample configuration file is installed at `$(brew --prefix)/share/siphai-mcp/.env.example`. Copy it to `.env` in your working directory before running `siphai-mcp`.

## Automation & Maintenance

### Automatic Formula Updates

Both `SiphAI-SOC/atomic-installer` and `SiphAI-SOC/log-streamer` send a `repository_dispatch` (`bump-formula`) event to this repository when a new `v*` release is published.

The `.github/workflows/bump-formula.yml` workflow:

1. Downloads `SHA256SUMS.txt` from the GitHub Release via `scripts/update-formula.py`.
2. Verifies the updated formula on both `macos-15` and `ubuntu-24.04` (`brew audit --strict`, `brew install`, `brew test`).
3. Commits and pushes directly to `main` if all checks pass.

To enable automatic updates, create an organization-level secret named `HOMEBREW_TAP_TOKEN` with a fine-grained PAT that has `Contents: Read and write` (for `repository_dispatch`) on `SiphAI-SOC/homebrew-tap` (or a classic PAT with `repo` scope). If the secret is unset, upstream releases still succeed with a warning.

### Manual Update

```sh
python3 scripts/update-formula.py --formula atomic-installer --version 0.1.1
python3 scripts/update-formula.py --formula log-streamer --version 0.2.0
python3 scripts/update-formula.py --formula siphai-mcp --version 0.2.0
```
