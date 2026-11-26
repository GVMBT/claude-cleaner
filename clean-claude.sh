#!/bin/bash
# =========================================================
# HARD RESET: Полная зачистка всех следов Claude Code, 
# Desktop, VS Code и системных токенов macOS
# PVNDORA Services: https://t.me/pvndora_vpn_bot
# =========================================================
echo "=== Starting Claude Code and Desktop environment cleanup (macOS) ==="

# 1. Kill running processes
echo "[1/6] Stopping background processes..."
pkill -f -9 "Claude" 2>/dev/null
pkill -f -9 "claude" 2>/dev/null

# 2. Remove credentials from macOS Keychain
echo "[2/6] Deleting tokens from macOS Keychain..."
security delete-generic-password -s "Claude Code-credentials" 2>/dev/null
security delete-generic-password -s "Claude" 2>/dev/null
security delete-generic-password -l "Claude" 2>/dev/null

# 3. Remove Claude CLI configs, tokens and project history
echo "[3/6] Purging Claude Code configuration and cache..."
rm -rf ~/.claude
rm -f ~/.claude.json
rm -rf ~/.config/claude
rm -rf ~/.cache/claude-code
rm -rf ~/.local/state/claude
rm -f ~/.local/bin/claude

# 4. Remove Claude Desktop app data
echo "[4/6] Purging Claude Desktop data..."
rm -rf ~/Library/Application\ Support/Claude
rm -rf ~/Library/Caches/com.anthropic.claudefordesktop
rm -rf ~/Library/Caches/com.anthropic.claudefordesktop.ShipIt
rm -rf ~/Library/Preferences/com.anthropic.claudefordesktop.plist
rm -rf ~/Library/Saved\ Application\ State/com.anthropic.claudefordesktop.savedState

# 5. Clear VS Code extension global storage
echo "[5/6] Clearing VS Code extension tokens..."
rm -rf ~/Library/Application\ Support/Code/User/globalStorage/saoudrizwan.claude-dev
rm -rf ~/Library/Application\ Support/Code/User/globalStorage/*claude*

# 6. Flush DNS
echo "[6/6] Flushing DNS cache..."
sudo dscacheutil -flushcache 2>/dev/null; sudo killall -HUP mDNSResponder 2>/dev/null

echo ""
echo "✓ Clean complete! Your macOS environment has been completely reset."
echo "You can now safely log in to your fresh Claude account."
