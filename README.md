<p align="center">
  <img src="docs/logo.svg" alt="PulseReader logo" width="96">
</p>

<h1 align="center">PulseReader Homebrew tap</h1>

<p align="center">Installs PulseReader: the Mac app, and the command-line programs for macOS and Linux.</p>

| The Mac app | The terminal app |
| --- | --- |
| <img src="https://raw.githubusercontent.com/PulseReader/pulse_app/main/docs/viewer.png" alt="The PulseReader app's log viewer"> | <img src="https://raw.githubusercontent.com/PulseReader/pulse_tui/main/docs/tui.png" alt="pulse-tui in a terminal"> |

| Program | What it does |
| --- | --- |
| [`pulsereader`](https://github.com/PulseReader/pulse_app) | The Mac app: reads, searches and follows logs in a window |
| [`pulse-tui`](https://github.com/PulseReader/pulse_tui) | Reads, searches and follows logs in the terminal |
| [`pulse-mcp`](https://github.com/PulseReader/pulse_mcp) | Lets an AI app read and search your logs |

## Install

```sh
brew install --cask pulsereader/tap/pulsereader
brew install pulsereader/tap/pulse-tui
brew install pulsereader/tap/pulse-mcp
```

Naming the tap in full tells Homebrew to trust that one program from it. `brew upgrade` updates them and `brew uninstall` removes them. The app needs macOS 12 or later, and until it is notarized you have to allow it once in System Settings > Privacy & Security.

## Update a formula or the cask

`release/publish.sh` in the PulseReader folder updates them after each release. A release also does it on its own when its repository has a `HOMEBREW_TAP_TOKEN` secret. To do it by hand once a release is published:

```sh
bash formula.sh pulse-tui 0.1.0
bash cask.sh 0.1.0
git add Formula Casks
git commit -m "Release 0.1.0"
git push
```
