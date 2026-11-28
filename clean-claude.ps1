# =========================================================
# Claude Local Cleanup Script (Windows PowerShell)
# Resets local application data, caches, credentials and extensions
# Repository: https://github.com/GVMBT/claude-cleaner
# NOTE: Run this script in a separate PowerShell window!
# =========================================================

Write-Host "Starting Claude local environment cleanup (Windows)..." -ForegroundColor Yellow

# 1. Stop Claude Desktop and CLI processes
Write-Host "[1/7] Stopping running Claude processes..." -ForegroundColor Cyan
Get-Process -Name "claude*", "Claude*" -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Get-CimInstance Win32_Process -Filter "Name = 'node.exe'" -ErrorAction SilentlyContinue | Where-Object { $_.CommandLine -match "@anthropic-ai[\\/]claude-code" } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
Start-Sleep -Seconds 1

# 2. Uninstall Windows MSIX package (Claude Desktop)
Write-Host "[2/7] Removing Windows MSIX app packages..." -ForegroundColor Cyan
Get-AppxPackage -Name "*Claude*" -ErrorAction SilentlyContinue | Where-Object { $_.Publisher -match "Anthropic" } | Remove-AppxPackage -ErrorAction SilentlyContinue

# 3. Remove npm CLI packages, binaries, shims and native install
Write-Host "[3/7] Removing Claude CLI binaries and npm shims..." -ForegroundColor Cyan
npm uninstall -g @anthropic-ai/claude-code 2>$null
Remove-Item -Path "$env:APPDATA\npm\claude", "$env:APPDATA\npm\claude.cmd", "$env:APPDATA\npm\claude.ps1" -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:APPDATA\npm\node_modules\@anthropic-ai" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:LOCALAPPDATA\Programs\Claude" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:LOCALAPPDATA\AnthropicClaude" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:USERPROFILE\.local\bin\claude.exe" -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:USERPROFILE\.local\share\claude" -Recurse -Force -ErrorAction SilentlyContinue

# 4. Wipe Claude Code configs, credentials, and temporary caches
Write-Host "[4/7] Purging Claude Code sessions, credentials and temporary caches..." -ForegroundColor Cyan
Remove-Item -Path "$env:USERPROFILE\.claude" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:USERPROFILE\.claude.json*" -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:LOCALAPPDATA\claude-cli-nodejs" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:TEMP\claude*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:TEMP\anthropic*" -Recurse -Force -ErrorAction SilentlyContinue

# 5. Wipe Claude Desktop app data & Native Messaging bridge directory
Write-Host "[5/7] Purging Claude Desktop data (vm_bundles) & Claude Code app data..." -ForegroundColor Cyan
Remove-Item -Path "$env:APPDATA\Claude" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:APPDATA\Claude Code" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:APPDATA\Claude-3p" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:LOCALAPPDATA\Claude" -Recurse -Force -ErrorAction SilentlyContinue

# 6. Remove NativeMessagingHosts registry keys from browsers
Write-Host "[6/7] Removing NativeMessagingHosts browser registry bindings..." -ForegroundColor Cyan
$browsers = @('Google\Chrome', 'Microsoft\Edge', 'Chromium', 'BraveSoftware\Brave-Browser')
foreach ($b in $browsers) {
    Remove-Item "HKCU:\Software\$b\NativeMessagingHosts\com.anthropic.*" -Recurse -Force -ErrorAction SilentlyContinue
}

# 7. Clear Claude extension storage in IDEs (VS Code, Cursor, Windsurf, VSCodium)
Write-Host "[7/7] Purging Claude extension storage from editors..." -ForegroundColor Cyan
$editors = @("Code", "Code - Insiders", "Cursor", "Windsurf", "VSCodium")
foreach ($editor in $editors) {
    $storagePath = "$env:APPDATA\$editor\User\globalStorage\anthropic.claude-code"
    if (Test-Path $storagePath) {
        Remove-Item -Path $storagePath -Recurse -Force -ErrorAction SilentlyContinue
    }
}
Remove-Item -Path "$env:USERPROFILE\.vscode\extensions\anthropic.claude-code*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:USERPROFILE\.vscode-insiders\extensions\anthropic.claude-code*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:USERPROFILE\.cursor\extensions\anthropic.claude-code*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:USERPROFILE\.windsurf\extensions\anthropic.claude-code*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:USERPROFILE\.vscode-oss\extensions\anthropic.claude-code*" -Recurse -Force -ErrorAction SilentlyContinue

# Delete Windows Credential Manager entries (locale-independent for English & Russian Windows)
cmdkey /list | Select-String -Pattern "(Target|Цель):\s*(.*)" | ForEach-Object {
    # Group 2 keeps the full target name: it contains colons itself (LegacyGeneric:target=...)
    $target = $_.Matches[0].Groups[2].Value.Trim()
    if ($target -match "claude|anthropic") {
        cmdkey /delete:$target
    }
}

# Verification
Write-Host ""
$clean = $true
if (Test-Path "$env:USERPROFILE\.claude") {
    Write-Host "[-] Warning: $env:USERPROFILE\.claude is still present." -ForegroundColor Yellow
    $clean = $false
}
if (Test-Path "$env:APPDATA\Claude") {
    Write-Host "[-] Warning: $env:APPDATA\Claude is still present." -ForegroundColor Yellow
    $clean = $false
}
if (Test-Path "$env:APPDATA\npm\node_modules\@anthropic-ai") {
    Write-Host "[-] Warning: npm global package @anthropic-ai is still present." -ForegroundColor Yellow
    $clean = $false
}

if ($clean) {
    Write-Host "[+] Clean complete! Local Claude files, credentials, and caches have been removed." -ForegroundColor Green
} else {
    Write-Host "[!] Cleanup finished with warnings. Please check the items above." -ForegroundColor Yellow
}
