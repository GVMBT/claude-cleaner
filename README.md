# Claude Cleaner (Windows & macOS)

Utility scripts for **hard resetting and wiping all local authentication, session caches, and antifraud fingerprint tokens** for:
- **Claude Code** (Anthropic CLI)
- **Claude Desktop & 3p** (Electron Apps)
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
3. CLI Node.js data:
   - **Windows:** %LOCALAPPDATA%\claude-cli-nodejs
4. Electron caches:
   - **Windows:** %APPDATA%\Claude, %APPDATA%\Claude-3p, %LOCALAPPDATA%\Claude
   - **macOS:** ~/Library/Application Support/Claude, ~/Library/Application Support/Claude-3p
5. IDE extension storage (saoudrizwan.claude-dev, nthropic.claude-code, *claude* in VS Code, Cursor, Windsurf, VSCodium).
6. System credentials:
   - **Windows:** Windows Credential Manager entries matching claude or nthropic.
   - **macOS:** Keychain entries (Claude Code-credentials, Claude).
7. DNS cache flush (ipconfig /flushdns / dscacheutil -flushcache).