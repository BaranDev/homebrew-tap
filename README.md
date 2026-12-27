# barandev/tap

Homebrew tap and Scoop bucket for [Claude Launcher](https://github.com/BaranDev/claude-code-launcher), a terminal app that finds and reopens every Claude Code chat from every project.

An unofficial community tool, not affiliated with or endorsed by Anthropic.

## Homebrew, on macOS and Linux

```bash
brew install barandev/tap/claude-code-launcher
```

## Scoop, on Windows

```powershell
scoop bucket add barandev https://github.com/BaranDev/homebrew-tap
scoop install barandev/claude-code-launcher
```

## Chocolatey, on Windows

Open the terminal as administrator first.

```powershell
choco install claude-code-launcher
```

It comes from the [Chocolatey community store](https://community.chocolatey.org/packages/claude-code-launcher). The [chocolatey](chocolatey) folder here holds its source.

winget is coming soon. npm and Cargo have it too. See [every way to install it](https://github.com/BaranDev/claude-code-launcher#install).

## After that

Run `claude-launcher`. The first start can add the short `ccl` command. It needs [Claude Code](https://docs.anthropic.com/en/docs/claude-code) 2.1.335 or newer.

| | Update | Remove |
| --- | --- | --- |
| Homebrew | `brew upgrade claude-code-launcher` | `brew uninstall claude-code-launcher` |
| Scoop | `scoop update claude-code-launcher` | `scoop uninstall claude-code-launcher` |
| Chocolatey | `choco upgrade claude-code-launcher` | `choco uninstall claude-code-launcher` |

Run `claude-launcher uninstall` before you remove it. That takes out everything the launcher set up, and your chats stay.

## Checked after every release

Each new version is installed from every store on clean computers and opened like a new user would. See the [last runs](https://github.com/BaranDev/homebrew-tap/actions).

Found a problem? [Open an issue](https://github.com/BaranDev/claude-code-launcher/issues).
