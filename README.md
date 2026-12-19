# Chrome Optimizer Pack
![Chrome Optimizer Pack Preview](assets/preview.png)

A lightweight, one-click optimization script and extension pack for **Google Chrome** (and **Chromium** on Linux). Built to reduce RAM/CPU usage and eliminate background bloat without third-party executables.

## Quick Start

Run the command for your OS, select **`[1]`** to optimize, and choose **`[Y/n]`** for the extension pack.

### Windows (Run PowerShell as Administrator)

```powershell
irm https://raw.githubusercontent.com/aliOSman33/Chrome-Optimizer-Pack/refs/heads/main/windows/optimize.ps1 | iex
```

* After running, open Chrome, wait 10 seconds, and click **"Enable extension"** in the top-right menu.

### Linux (Terminal)

```bash
curl -fsSL https://raw.githubusercontent.com/aliOSman33/Chrome-Optimizer-Pack/refs/heads/main/linux/optimize.sh | sudo bash
```

* Queued extensions activate automatically upon launching the browser.

## What It Does

* **Enterprise Policy Tweaks:** Disables background apps when closed, forces GPU acceleration, turns off telemetry and prefetching, enables Memory Saver, and hides update promo tabs.
* **Safe Cache Cleanup:** Wipes accumulated `Cache`, `Code Cache`, and `GPUCache` folders while keeping your bookmarks, history, cookies, and saved passwords completely safe.
* **Lightweight Extension Pack (`[Y/n]`):** Queues **uBlock Origin Lite** (ad/tracker blocker) and **Auto Tab Discard** (suspends idle tabs).
* **One-Click Restore:** Run the exact same command above and select **`[2] Restore Defaults`** to cleanly revert all changes.

## Contributing & License

* Found a bug or have an idea? Open an issue on the [Issues Page](../../issues) using the **Bug Report** template.
* Developed with AI assistance for scripting and documentation.
* Licensed under the **GNU General Public License v3.0 (GPL-3.0)**.
