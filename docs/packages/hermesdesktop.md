# <img src="https://cdn.jsdelivr.net/gh/virtualex-itv/chocolatey-packages@b19e89ab3ebe0f78a9ea5eca8095633f0781901f/icons/hermes-desktop.png" width="32" height="32"/> [![Hermes Desktop](https://img.shields.io/chocolatey/v/hermes-desktop.svg?label=Hermes+Desktop)](https://community.chocolatey.org/packages/hermes-desktop) [![Hermes Desktop](https://img.shields.io/chocolatey/dt/hermes-desktop.svg)](https://community.chocolatey.org/packages/hermes-desktop)

## Usage

To install Hermes Desktop, run the following command from the command line or from PowerShell:

```powershell
choco install hermes-desktop
```

To upgrade Hermes Desktop, run the following command from the command line or from PowerShell:

```powershell
choco upgrade hermes-desktop
```

To uninstall Hermes Desktop, run the following command from the command line or from PowerShell:

```powershell
choco uninstall hermes-desktop
```

## Description

Hermes Desktop is the native AI agent from Nous Research, providing persistent memory, focused automation, isolated subagents, web browsing, and multi-model reasoning across Telegram, Discord, Slack, WhatsApp, Signal, Email, and CLI - one agent, one memory, every surface.

* **Chat with the full agent** - streaming responses, live tool activity, structured tool summaries, and shared conversation history with the CLI and gateway.
* **Side-by-side previews** - render web pages, files, and tool outputs in a right-hand pane while you keep chatting.
* **File browser, voice, and a real settings UI** - explore the working directory, talk to Hermes and hear it back, and manage providers / models / tools / credentials without dropping to a config file.
* **Stays current** - built-in updates keep the app and agent current.

**Install type**

* Windows 11 22H2 or later: the vendor's signed MSIX app (about a 4.3 GB download), which updates itself.
* Windows 10, older Windows 11 and the SYSTEM account: the source install built by Hermes Setup.
* An existing install keeps its type on upgrade.

Package parameters: `/MSIX` switches an existing source install to the MSIX app and keeps your data. `/Source` forces the source install. Example: `choco install hermes-desktop --params "/Source"`

Uninstalling keeps your Hermes data in `%LOCALAPPDATA%\hermes`.

MIT licensed. Paid tiers include monthly credits for the Nous Portal (300+ models and built-in tool use).

**Please Note**: This is an automatically updated package. If you find it is out of date by more than a day or two, please contact the maintainer(s) and let them know the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/hermes-desktop)

[Software Site](https://hermes-agent.nousresearch.com/desktop)

[Package Source](https://github.com/virtualex-itv/chocolatey-packages/tree/master/automatic/hermes-desktop)
