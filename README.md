<p align="center">
  <img src="assets/tessera-logo.png" alt="Tessera" width="72" />
</p>

<h1 align="center">Tessera</h1>

<p align="center">
  <strong>Fast, local-first Python and AI notebooks.</strong><br />
  Available as a lightweight desktop app and a terminal-launched browser workspace.
</p>

<p align="center">
  <a href="https://github.com/Vs153698/tessera-releases/releases/latest"><strong>Latest Release</strong></a> &middot;
  <a href="#desktop-app">Desktop App</a> &middot;
  <a href="#browser-cli">Browser CLI</a> &middot;
  <a href="#auto-updates">Auto-Updates</a> &middot;
  <a href="#privacy">Privacy</a>
</p>

---

> This repository distributes official signed **Tessera** installers, CLI archives, and the auto-update feed. Source code is maintained separately.

## Highlights

- **Desktop & Browser CLI parity** — launch the exact same full workspace from a native window or by typing `tessera` in any folder.
- **Automatic AI Agent Graphs** — visualize multi-agent flows, tool calls, MCP servers, and RAG steps directly from the output header with animated directional links.
- **LLM Call Inspector & Eval Matrix** — inspect prompts, replies, latency, and token usage with API keys masked automatically.
- **Visual SQL Studio & Charts** — browse SQLite/DataFrame tables, build joins visually, filter rows inline, and export charts.
- **Safe Git & GitHub sync** — multi-account support, side-by-side split diffs, automatic `.gitignore`, and `.env.example` syncing without leaking secrets.
- **13 themes & Liquid Glass** — including warm Paper, Forest, and OLED Pitch Black.
- **Standard `.ipynb` files** — local, offline-capable, autosaved every two seconds.

---

## Desktop App

Download the latest installer from [**Releases**](https://github.com/Vs153698/tessera-releases/releases/latest):

| Platform | File | Notes |
| --- | --- | --- |
| **macOS (Apple Silicon)** | `Tessera_<version>_aarch64.dmg` | Signed updater artifacts included |
| **Windows (x64)** | `Tessera_<version>_x64-setup.exe` / `.msi` | Signed updater artifacts included |
| **Linux (x64)** | `Tessera_<version>_amd64.AppImage` / `.deb` | AppImage runs with zero install |

### macOS installation tip

Open the `.dmg` and drag **Tessera** into **Applications**. Builds are currently ad-hoc signed without an Apple Developer ID notarization ticket — if macOS Gatekeeper blocks the first launch, allow it in **System Settings → Privacy & Security → Open Anyway**, run `xattr -cr /Applications/Tessera.app`, or install via `brew install --cask --no-quarantine vs153698/tessera-releases/tessera`.

---

## Browser CLI

Prefer working from the terminal? Install the `tessera` command once and open any project folder in your browser.

### macOS & Linux (one-line installer)

```sh
curl -fsSL https://raw.githubusercontent.com/Vs153698/tessera-releases/main/install.sh | sh
```

Then run:

```sh
cd your-project
tessera
```

### Homebrew (macOS & Linux)

```sh
brew tap vs153698/tessera-releases https://github.com/Vs153698/tessera-releases
brew trust vs153698/tessera-releases
brew install --formula vs153698/tessera-releases/tessera   # browser CLI
# or desktop app (.app):
brew install --cask vs153698/tessera-releases/tessera
tessera
```

### Windows (winget)

Template manifest is included under [`winget/tessera.yaml`](winget/tessera.yaml). Once indexed, install with:

```powershell
winget install Vs153698.Tessera
tessera
```

### CLI commands

```text
tessera [dir] [--port PORT] [--no-browser]   Open a folder in your browser
tessera update [--check]                     Check or install the latest release
tessera --version                            Print version
tessera --help                               Show help
```

> **Note:** Full studio parity (SQL Studio, Git/GitHub, AI Inspector, MCP) uses Node.js 18+ if available on your machine, and Python 3.9+ for running notebook cells.

---

## Auto-Updates

- **Desktop App:** Checks the signed release feed (`latest.json`) automatically in the background (toggleable in **Settings → Updates**). Updates are cryptographically verified before installing and restarting.
- **Browser CLI:** Run `tessera update --check` to check for new versions, or `tessera update` to upgrade in place.

---

## Verify Downloads (SHA-256)

Each CLI release archive includes a matching `.sha256` file on the release page:

```sh
shasum -a 256 -c tessera-aarch64-apple-darwin.tar.gz.sha256   # macOS
sha256sum -c tessera-x86_64-unknown-linux-gnu.tar.gz.sha256   # Linux
```

---

## Privacy

Tessera runs locally on your machine. Notebooks, databases, outputs, and API keys stay private on your computer. Outbound network requests occur only when you call an AI model, install Python packages, connect GitHub, or check for updates.

---

## Support & Issues

Report bugs or request features in the [**Issues**](https://github.com/Vs153698/tessera-releases/issues) tab with your OS, Tessera version (`tessera --version` or **Settings → Updates**), and steps to reproduce.
