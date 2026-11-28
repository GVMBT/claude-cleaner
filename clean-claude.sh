#!/bin/bash
# =========================================================
# HARD RESET: Полная зачистка всех следов Claude Code, 
# Desktop, IDE (VS Code, Cursor, Windsurf), 
# NativeMessagingHosts браузеров и токенов macOS
# PVNDORA Services: https://t.me/pvndora_vpn_bot
# =========================================================
echo === Starting comprehensive Claude cleanup (macOS) ===

# 1. Kill running processes
echo [1/8] Stopping background processes...
pkill -f -9 Claude 2>/dev/null
pkill -f -9 claude 2>/dev/null
pkill -f -9 Cursor 2>/dev/null
pkill -f -9 Windsurf 2>/dev/null

# 2. Remove credentials from macOS Keychain
echo [2/8] Deleting tokens from macOS Keychain...
security delete-generic-password -s Claude Code-credentials 2>/dev/null
security delete-generic-password -s Claude 2>/dev/null
security delete-generic-password -l Claude 2>/dev/null

# 3. Remove Claude CLI configs, tokens and project history
echo [3/8] Purging Claude Code configuration and cache...
rm -rf ~/.claude
rm -f ~/.claude.json
rm -rf ~/.config/claude
rm -rf ~/.cache/claude-code
rm -rf ~/.local/state/claude
rm -f ~/.local/bin/claude
npm uninstall -g @anthropic-ai/claude-code 2>/dev/null

# 4. Remove Claude Desktop app data
echo [4/8] Purging Claude Desktop data...
rm -rf ~/Library/Application\ Support/Claude
rm -rf ~/Library/Application\ Support/Claude\ Code
rm -rf ~/Library/Application\ Support/Claude-3p
rm -rf ~/Library/Caches/com.anthropic.claudefordesktop
rm -rf ~/Library/Caches/com.anthropic.claudefordesktop.ShipIt
rm -rf ~/Library/Preferences/com.anthropic.claudefordesktop.plist
rm -rf ~/Library/Saved\ Application\ State/com.anthropic.claudefordesktop.savedState

# 5. Remove browser NativeMessagingHosts bindings
echo [5/8] Removing browser NativeMessagingHosts...
rm -rf ~/Library/Application\ Support/Google/Chrome/NativeMessagingHosts/com.anthropic.* 2>/dev/null
rm -rf ~/Library/Application\ Support/Microsoft\ Edge/NativeMessagingHosts/com.anthropic.* 2>/dev/null
rm -rf ~/Library/Application\ Support/BraveSoftware/Brave-Browser/NativeMessagingHosts/com.anthropic.* 2>/dev/null
rm -rf ~/Library/Application\ Support/Chromium/NativeMessagingHosts/com.anthropic.* 2>/dev/null

# 6. Clear IDE extension storage and physical extensions
echo [6/8] Clearing IDE extension tokens and globalStorage...
for editor in Code Code - Insiders Cursor Windsurf VSCodium; do
    rm -rf C:\Users\GVMBT/Library/Application Support//User/globalStorage/saoudrizwan.claude-dev 2>/dev/null
    rm -rf C:\Users\GVMBT/Library/Application Support//User/globalStorage/anthropic.claude-code 2>/dev/null
    rm -rf C:\Users\GVMBT/Library/Application Support//User/globalStorage/*claude* 2>/dev/null
done
rm -rf ~/.vscode/extensions/anthropic.claude-code* 2>/dev/null
rm -rf ~/.cursor/extensions/anthropic.claude-code* 2>/dev/null
rm -rf ~/.windsurf/extensions/anthropic.claude-code* 2>/dev/null

# 7. Clear temporary directories
echo [7/8] Cleaning temporary session dumps...
rm -rf /tmp/claude* 2>/dev/null
rm -rf /tmp/anthropic* 2>/dev/null

# 8. Flush DNS
echo [8/8] Flushing DNS cache...
sudo dscacheutil -flushcache 2>/dev/null; sudo killall -HUP mDNSResponder 2>/dev/null

echo "
echo ✓ Cleanup complete! All device fingerprints and session tokens have been purged.
echo The macOS environment is ready for clean proxy setup and fresh account onboarding.