# Arian’s Homebrew tap

Install a single command directly, or add the tap once with `brew tap arian24b/tap`.

```sh
brew install arian24b/tap/dotgo
dotgo config
```

## Command-line tools

| Install | Purpose | First command |
| --- | --- | --- |
| `brew install arian24b/tap/aitc` | [Count tokens and estimate prompt costs](https://github.com/arian24b/aitc) | `aitc --help` |
| `brew install arian24b/tap/cfui` | [Find the bundled Python CLI development skill](https://github.com/arian24b/cfui) | `cfui skill` |
| `brew install arian24b/tap/dokploytools` | [Manage Dokploy panels](https://github.com/arian24b/dokploytools) | `dpt --help` |
| `brew install arian24b/tap/dotgo` | [Compare and sync dotfiles](https://github.com/arian24b/dotgo) | `dotgo config` |
| `brew install arian24b/tap/hwstat` | [Inspect system stats and Linux battery settings](https://github.com/arian24b/hwstat) | `hwstat info` |
| `brew install arian24b/tap/linkcovery` | [Manage bookmarks in a terminal or browser](https://github.com/arian24b/linkcovery) | `linkcovery --help` |
| `brew install arian24b/tap/mirrorknife` | [Benchmark DNS servers and package mirrors](https://github.com/arian24b/mirrorknife) | `mirrorknife init` |
| `brew install arian24b/tap/ollamatools` | [Manage Ollama models and backups](https://github.com/arian24b/ollamatools) | `ollamatools --help` |
| `brew install arian24b/tap/pem` | [Run and schedule Python jobs](https://github.com/arian24b/pem) | `pem --help` |
| `brew install arian24b/tap/pulsecheck` | [Monitor uptime and TLS expiry](https://github.com/arian24b/pulsecheck) | `pck --help` |
| `brew install arian24b/tap/sshin` | [Open and log SSH sessions](https://github.com/arian24b/sshin) | `sshin` |
| `brew install arian24b/tap/wpguard` | [Scan and back up WordPress sites](https://github.com/arian24b/wpguard) | `wpg --help` |

### Setup notes

- `mirrorknife init` writes sample DNS and mirror lists in the current directory.
- `ollamatools` also installs `ollama-tool-cli`. Listing and updating models requires Ollama on your PATH.
- `sshin` reads `~/.config/sshin/servers.conf` with one `alias:user@host:port:key_path` per line. It runs `sudo su -` remotely and saves session output locally. Logs may contain secrets.
- For WordPress site operations, use Linux with PHP and a MySQL or MariaDB client, then run `wpguard setup`. The formula installs the base package without optional S3 or MySQL extras.
- Python tools use isolated environments. Homebrew pins the project sources by checksum. Python dependencies are resolved at install time.

## macOS app

[CornerBlack](https://github.com/arian24b/CornerBlack) requires Apple silicon and macOS 13 or newer.

```sh
brew install --cask arian24b/tap/cornerblack
```

## Automatic updates

[Update tap releases](https://github.com/arian24b/homebrew-tap/actions/workflows/releases.yml) checks GitHub Releases every 30 minutes. Use **Run workflow** on `main` to check immediately. GitHub may delay scheduled runs.

The scanner follows the latest stable `vX.Y.Z` or `X.Y.Z` release of each formula's matching arian24b repository. It pins the tag's commit, computes the archive SHA-256, and resets the Homebrew revision. CornerBlack uses its published `CornerBlack-arm64.zip` asset and a `vX.Y.Z` tag. Drafts, prereleases, unchanged versions, and older releases are ignored.

Each batch gets a pull request. A read-only macOS job installs and tests the changed packages from that exact commit, including signature verification and the app self-test for CornerBlack. The workflow squash-merges the PR into `main` only if installation succeeds, all reported commit checks pass, and the base commit is unchanged. Failures leave the tap unchanged and the next scan retries. The tap uses its built-in GitHub token with Actions PR creation enabled. The workflow never submits a review.
