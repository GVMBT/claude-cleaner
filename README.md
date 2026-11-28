# Claude Cleaner (macOS & Windows)

Utility scripts for **resetting and removing local application data, credentials, and caches** for:
- **Claude Code** (CLI)
- **Claude Desktop** (macOS .app / Windows MSIX / Electron)
- **Browser NativeMessagingHosts bindings** (Chrome, Edge, Brave, Chromium)
- **Official Claude extensions in IDEs** (VS Code, Cursor, Windsurf, VSCodium)

Developed by **PVNDORA AI & VPN Services** (https://t.me/pvndora_vpn_bot).

---

## 🚀 Quick Execution (Single-Command Run)

### 🍏 macOS (Terminal)
Open Terminal and run:
```bash
curl -fsSL https://raw.githubusercontent.com/GVMBT/claude-cleaner/main/clean-claude.sh | bash
```

### 🪟 Windows (PowerShell)
Open PowerShell and run:
```powershell
irm https://raw.githubusercontent.com/GVMBT/claude-cleaner/main/clean-claude.ps1 | iex
```

---

## 🛡️ What gets removed locally:
1. `~/.claude/` (Local CLI configuration, session history, memory, auth tokens).
2. `~/.claude.json*` (Global CLI configuration).
3. CLI Node.js data & global npm package (`@anthropic-ai/claude-code`, local cache).
4. System credentials:
   - **macOS:** Claude tokens in macOS Keychain (`Claude Code-credentials`, `Claude Safe Storage`).
   - **Windows:** Windows Credential Manager entries matching `claude` or `anthropic`.
5. Desktop application data & caches:
   - **macOS:** `~/Library/Application Support/Claude`, `~/Library/Caches/com.anthropic.claudefordesktop`, preferences, logs, and `/Applications/Claude.app`.
   - **Windows:** `%APPDATA%\Claude` (including virtual machine bundles), `%APPDATA%\Claude Code`, and Windows MSIX package.
6. Browser NativeMessagingHosts manifests (`com.anthropic.*`) in Chrome, Edge, Brave, Chromium.
7. Official Claude extension global storage and extension packages in VS Code, Cursor, Windsurf, VSCodium (without touching third-party extensions like Cline).
8. Temporary socket and session dumps.

> **Note:** This utility removes only local files and credentials on your machine. It does not alter your account standing or data stored remotely on Anthropic servers.
