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
