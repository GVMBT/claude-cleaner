#!/bin/bash

# =========================================================
# Claude Local Cleanup Script (macOS / Linux)
# Resets local application data, caches, credentials and extensions
# Repository: https://github.com/GVMBT/claude-cleaner
# =========================================================

main() {
    echo "=== Starting Claude local environment cleanup (macOS / Linux) ==="

    # 1. Gracefully quit Claude Desktop and stop CLI processes
    echo "[1/7] Stopping running Claude processes..."
    osascript -e 'quit app "Claude"' 2>/dev/null || true
    for i in $(seq 10); do
        pgrep -x "Claude" >/dev/null || break
        sleep 0.5
    done
    pkill -x "Claude" 2>/dev/null || true
    pkill -x "claude" 2>/dev/null || true
    pkill -f '@anthropic-ai/claude-code' 2>/dev/null || true

    # 2. Purge tokens from macOS Keychain (loop until all instances deleted)
    if command -v security >/dev/null 2>&1; then
        echo "[2/7] Purging session credentials from Keychain..."
        while security delete-generic-password -s "Claude Code-credentials" >/dev/null 2>&1; do :; done
        while security delete-generic-password -s "Claude Safe Storage" >/dev/null 2>&1; do :; done
        while security delete-generic-password -s "Claude" >/dev/null 2>&1; do :; done
        while security delete-generic-password -l "Claude" >/dev/null 2>&1; do :; done
    fi

    # 3. Remove Claude CLI configuration, local cache, and binaries
    echo "[3/7] Purging Claude Code configuration and CLI caches..."
    rm -rf "$HOME/.claude"
    rm -f "$HOME"/.claude.json*
    rm -rf "$HOME/.config/claude"
    rm -rf "$HOME/.cache/claude-code"
    rm -rf "$HOME/.cache/claude-cli-nodejs"
    rm -rf "$HOME/Library/Caches/claude-cli-nodejs"
    rm -rf "$HOME/.local/state/claude"
    rm -rf "$HOME/.local/share/claude"
    rm -f "$HOME/.local/bin/claude"
    if command -v npm >/dev/null 2>&1; then
        npm uninstall -g @anthropic-ai/claude-code 2>/dev/null || true
    fi

    # 4. Remove Claude Desktop app data and preferences
    echo "[4/7] Purging Claude Desktop data and caches..."
    rm -rf "$HOME/Library/Application Support/Claude"
    rm -rf "$HOME/Library/Application Support/Claude Code"
    rm -rf "$HOME/Library/Application Support/Claude-3p"
    rm -rf "$HOME/Library/Caches/com.anthropic.claudefordesktop"
    rm -rf "$HOME/Library/Caches/com.anthropic.claudefordesktop.ShipIt"
    rm -rf "$HOME/Library/HTTPStorages/com.anthropic.claudefordesktop"
    rm -rf "$HOME/Library/HTTPStorages/com.anthropic.claudefordesktop.binarycookies"
    rm -rf "$HOME/Library/Preferences/com.anthropic.claudefordesktop.plist"
    rm -rf "$HOME/Library/Saved Application State/com.anthropic.claudefordesktop.savedState"
    rm -rf "$HOME/Library/Logs/Claude"
    rm -rf "$HOME/Library/Logs/Claude-3p"
    rm -rf "/Applications/Claude.app" 2>/dev/null || true
    rm -rf "$HOME/Applications/Claude.app" 2>/dev/null || true
    if command -v brew >/dev/null 2>&1; then
        brew uninstall --cask claude 2>/dev/null || true
        brew uninstall claude-code 2>/dev/null || true
    fi

    # 5. Remove browser NativeMessagingHosts manifests
    echo "[5/7] Removing browser NativeMessagingHosts bindings..."
    # macOS (~/Library/Application Support/...) and Linux (~/.config/...) profile roots
    for dir in \
        "$HOME/Library/Application Support/Google/Chrome" \
        "$HOME/Library/Application Support/Microsoft Edge" \
        "$HOME/Library/Application Support/BraveSoftware/Brave-Browser" \
        "$HOME/Library/Application Support/Chromium" \
        "$HOME/.config/google-chrome" \
        "$HOME/.config/microsoft-edge" \
        "$HOME/.config/BraveSoftware/Brave-Browser" \
        "$HOME/.config/chromium"; do
        rm -f "$dir/NativeMessagingHosts/com.anthropic.claude_code_browser_extension.json" 2>/dev/null || true
        rm -f "$dir/NativeMessagingHosts/com.anthropic.claude_browser_extension.json" 2>/dev/null || true
    done

    # 6. Clear Claude IDE extensions and globalStorage (VS Code, Cursor, Windsurf, VSCodium)
    echo "[6/7] Purging Claude extension storage from editors..."
    for editor in "Code" "Code - Insiders" "Cursor" "Windsurf" "VSCodium"; do
        rm -rf "$HOME/Library/Application Support/$editor/User/globalStorage/anthropic.claude-code"
        rm -rf "$HOME/.config/$editor/User/globalStorage/anthropic.claude-code"
    done
    rm -rf "$HOME/.vscode/extensions/anthropic.claude-code"* 2>/dev/null || true
    rm -rf "$HOME/.vscode-insiders/extensions/anthropic.claude-code"* 2>/dev/null || true
    rm -rf "$HOME/.cursor/extensions/anthropic.claude-code"* 2>/dev/null || true
    rm -rf "$HOME/.windsurf/extensions/anthropic.claude-code"* 2>/dev/null || true
    rm -rf "$HOME/.vscode-oss/extensions/anthropic.claude-code"* 2>/dev/null || true

    # 7. Remove temporary dumps
    echo "[7/7] Cleaning temporary socket dumps..."
    rm -rf /tmp/claude* 2>/dev/null || true
    rm -rf /tmp/anthropic* 2>/dev/null || true
    rm -rf "${TMPDIR:-/tmp}"/claude* 2>/dev/null || true
    rm -rf "${TMPDIR:-/tmp}"/anthropic* 2>/dev/null || true

    # Verification
    echo ""
    local clean=true
    if [ -d "$HOME/.claude" ]; then
        echo "[-] Warning: $HOME/.claude still present."
        clean=false
    fi
    if command -v security >/dev/null 2>&1; then
        if security find-generic-password -s "Claude Code-credentials" >/dev/null 2>&1; then
            echo "[-] Warning: Claude Code token still in Keychain."
            clean=false
        fi
    fi

    if [ "$clean" = true ]; then
        echo "[+] Clean complete! Local Claude files, credentials, and caches have been removed."
    else
        echo "[!] Cleanup finished with warnings. Please check the items above."
    fi
}

main "$@"
