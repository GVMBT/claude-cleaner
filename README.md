# Claude Cleaner (Windows & macOS)

Utility scripts for **hard resetting and wiping all local authentication, session caches, and antifraud fingerprint tokens** for:
- **Claude Code** (Anthropic CLI)
- **Claude Desktop** (Electron App)
- **VS Code Extensions** (Claude Dev, Cline, Roo Code)

Developed by **PVNDORA AI & VPN Services** (https://t.me/pvndora_vpn_bot).

---

## 🚀 Quick Execution (Single-Command Run)

### 🪟 Windows (PowerShell)
Run PowerShell as Administrator or regular user and execute:
```powershell
irm https://raw.githubusercontent.com/GVMBT/claude-cleaner/main/clean-claude.ps1 | iex
```

### 🍏 macOS / Linux (Terminal)
Open Terminal and run:
```bash
curl -fsSL https://raw.githubusercontent.com/GVMBT/claude-cleaner/main/clean-claude.sh | bash
```

---

## 🛡️ What gets removed:
1. `~/.claude/` (All tokens, `auth.db`, `.credentials.json`, transcripts, snapshots).
2. `~/.claude.json` (Global configuration and account ID binding).
3. System credentials:
   - **macOS:** Keychain entries (`Claude Code-credentials`, `Claude`).
   - **Windows:** Windows Credential Manager entries.
4. Electron caches (`%APPDATA%\Claude` / `~/Library/Application Support/Claude`).
5. VS Code extension storage (`saoudrizwan.claude-dev`, `anthropic.claude-code`).
6. DNS cache flush.
