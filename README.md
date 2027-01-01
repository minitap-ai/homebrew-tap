# Homebrew Tap for Minitap

Homebrew formulae and casks for [Minitap](https://github.com/minitap-ai) tools.

## minitest-cli is not published here

`minitest-cli` is installed with uv, and keeps itself up to date:

```bash
brew uninstall minitest-cli   # if you installed an old version from this tap
uv tool install minitest-cli
```

See the [minitest-cli README](https://github.com/minitap-ai/minitest-cli#installation)
for the one-line installer.

## Available Formulae

| Formula | Description |
|---------|-------------|
| `minitap` | Minitap CLI: run code in EU microVM sandboxes with `minitap machines` ([machines.minitap.ai](https://machines.minitap.ai)) |
| `ons` | Former name of the Minitap Machines CLI, kept so existing installs can move to `minitap` |

```bash
brew install minitap-ai/tap/minitap
```

Coming from `ons`: `brew uninstall ons && brew install minitap-ai/tap/minitap` (the `minitap` formula installs `ons` too, so the two conflict).

A Homebrew-installed `minitap` does not update itself: it tells you to run `brew upgrade minitap`, which works once the new formula lands here.

## Available Casks

| Cask | Description |
|------|-------------|
| `minitest-connector` | Lets Minitest test devices reach apps inside your private network |
<!-- ONS-728 production MCP check -->
