# Chrome Optimizer Pack

A lightweight, one-click optimization utility and essential extension pack for **Google Chrome** (and **Chromium** on Linux), designed to reduce RAM/CPU usage and eliminate background bloat without third-party executables.

## Supported Systems

Designed for **Windows 10 / 11** (via PowerShell) and **Linux distributions** (Ubuntu, Linux Mint, Debian, Arch, Fedora, etc. via Bash).

Supports **Google Chrome** out-of-the-box on both platforms, as well as **Chromium** on Linux.

## Features

* **Official Enterprise Policy Enforcement:**
  * **Disables Background Mode (`BackgroundModeEnabled`):** Prevents Chrome from staying active in the system tray and consuming RAM after you close the window.
  * **Enforces Built-in Memory Saver (`HighEfficiencyModeEnabled`):** Automatically frees up memory from inactive tabs.
  * **Forces GPU Hardware Acceleration (`HardwareAccelerationModeEnabled`):** Offloads rendering tasks to your GPU for smoother scrolling and video playback.
  * **Disables Telemetry & Crash Reports (`MetricsReportingEnabled`):** Stops background usage data collection.
  * **Disables Aggressive Prefetching (`NetworkPredictionOptions`):** Prevents Chrome from preloading unclicked pages to save CPU and bandwidth.
  * **Disables Promotional Tabs (`PromotionalTabsEnabled`):** Removes "What's New" tabs after browser updates.
* **Safe Bloat Cache Cleanup:**
  * Automatically wipes accumulated `Cache`, `Code Cache`, and `GPUCache` directories.
  * **Your bookmarks, saved passwords, cookies, and browsing history remain 100% untouched.**
* **Optional Lightweight Extension Pack (`[Y/n]`):**
  * **uBlock Origin Lite:** Blocks heavy ads and trackers using minimal RAM/CPU (Manifest V3 native).
  * **Auto Tab Discard:** Suspends idle background tabs to cut memory consumption by up to 60%.
* **Interactive Menu (`Optimize` / `Restore`):**
  * Run a single command to either apply all optimizations or cleanly revert back to default Chrome settings.

## Installation & Usage

### Windows (Run PowerShell as Administrator)

Open PowerShell as Administrator and run:

```powershell
irm https://raw.githubusercontent.com/aliOSman33/Chrome-Optimizer-Pack/refs/heads/main/windows/optimize.ps1 | iex
```

* Select **`[1]`** to optimize Chrome and choose **`[Y/n]`** for the extension pack.
* **Note for Windows Users:** Due to Chrome's security policies on non-domain PCs, open Chrome after running the script, wait 10 seconds, and click **"Enable extension"** in the top-right menu.

### Linux (Debian, Ubuntu, Mint, Arch, Fedora, etc.)

Open your terminal and run:

```bash
curl -fsSL https://raw.githubusercontent.com/aliOSman33/Chrome-Optimizer-Pack/refs/heads/main/linux/optimize.sh | sudo bash
```

* Select **`[1]`** to optimize Chrome/Chromium and choose **`[Y/n]`** for the extension pack.
* On Linux, queued extensions activate automatically upon launching the browser.

## Uninstallation / Restore Defaults

To cleanly remove all custom policies and extension entries (reverting Google Chrome back to stock settings), simply run the **exact same command** for your OS above and select **`[2] Restore Defaults`**.

> **Note:** Your personal browser data (bookmarks, history, and saved passwords) will never be deleted during optimization or restoration.

## 🤝 Contributing & Feedback

**Chrome Optimizer Pack is an open-source project built to save time and revive older systems.** Because system configurations vary, your testing and feedback are always welcome.

* **Found a bug or an issue?** Please open a report on our [Issues Page](../../issues) using the **Bug Report** template.
* **Have an idea or improvement?** Feel free to fork the repository and submit a Pull Request, or share your suggestions in the Issues tab.

## 🤖 Acknowledgments

* Developed with extensive assistance from Artificial Intelligence (AI) for scripting, structure design, and documentation.

## License

This project is licensed under the GNU General Public License v3.0 (GPL-3.0).
