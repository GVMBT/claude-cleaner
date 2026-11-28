# Claude Cleaner (Windows & macOS)

Utility scripts for **hard resetting and wiping all local authentication, session caches, and antifraud fingerprint tokens** for:
- **Claude Code** (Anthropic CLI)
- **Claude Desktop** (MSIX / DMG / Electron App)
- **Browser NativeMessagingHosts** (Chrome, Edge, Brave, Chromium)
- **IDE Extensions** (VS Code, VS Code Insiders, Cursor, Windsurf, VSCodium)

Developed by **PVNDORA AI & VPN Services** (https://t.me/pvndora_vpn_bot).

---

## 🚀 Quick Execution (Single-Command Run)

### 🪟 Windows (PowerShell)
Run PowerShell as Administrator or regular user and execute:
`powershell
irm https://raw.githubusercontent.com/GVMBT/claude-cleaner/main/clean-claude.ps1 | iex
`

### 🍏 macOS / Linux (Terminal)
Open Terminal and run:
`ash
curl -fsSL https://raw.githubusercontent.com/GVMBT/claude-cleaner/main/clean-claude.sh | bash
`

---

## 🛡️ What gets removed:
1. ~/.claude/ (All tokens, uth.db, .credentials.json, transcripts, snapshots).
2. ~/.claude.json* (Global configuration and account ID binding).
3. CLI Node.js data & npm packages (@anthropic-ai/claude-code, %LOCALAPPDATA%\claude-cli-nodejs).
4. Windows MSIX Packages (Get-AppxPackage *Claude* | Remove-AppxPackage).
5. Electron & Desktop caches (%APPDATA%\Claude, %APPDATA%\Claude Code, %APPDATA%\Claude-3p).
6. Browser bindings: HKCU:\Software\*\NativeMessagingHosts\com.anthropic.*.
7. IDE extension storage & physical packages (VS Code, Cursor, Windsurf).
8. System credentials (Windows Credential Manager / macOS Keychain).
9. Temporary session files (%TEMP%\claude*, %TEMP%\anthropic*).
10. DNS cache flush (ipconfig /flushdns / dscacheutil -flushcache).