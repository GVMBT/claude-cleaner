# =========================================================
# HARD RESET: Полная зачистка всех следов Claude Code, 
# Desktop, VS Code и системных токенов Windows
# PVNDORA Services: https://t.me/pvndora_vpn_bot
# =========================================================
Write-Host "Starting Claude Code and Desktop environment cleanup..." -ForegroundColor Yellow

# 1. Kill all related processes
Write-Host "[1/6] Stopping background processes..." -ForegroundColor Cyan
Get-Process -Name "claude*", "Claude*", "node" -ErrorAction SilentlyContinue | Stop-Process -Force

# 2. Remove npm CLI packages and binaries
Write-Host "[2/6] Removing Claude CLI binaries and shims..." -ForegroundColor Cyan
npm uninstall -g @anthropic-ai/claude-code 2>$null
Remove-Item -Path "$env:APPDATA\npm\claude*" -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:APPDATA\npm\node_modules\@anthropic-ai" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:LOCALAPPDATA\Programs\Claude" -Recurse -Force -ErrorAction SilentlyContinue

# 3. Wipe Claude Code config, credentials, state, and history
Write-Host "[3/6] Purging all Claude Code sessions, credentials and cache..." -ForegroundColor Cyan
Remove-Item -Path "$env:USERPROFILE\.claude" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:USERPROFILE\.claude.json*" -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:LOCALAPPDATA\claude*" -Recurse -Force -ErrorAction SilentlyContinue

# 4. Wipe Claude Desktop cache and state
Write-Host "[4/6] Purging Claude Desktop application data..." -ForegroundColor Cyan
Remove-Item -Path "$env:APPDATA\Claude" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:LOCALAPPDATA\Claude" -Recurse -Force -ErrorAction SilentlyContinue

# 5. Clear VS Code extension global storage
Write-Host "[5/6] Clearing VS Code extension credentials..." -ForegroundColor Cyan
Remove-Item -Path "$env:APPDATA\Code\User\globalStorage\*claude*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$env:APPDATA\Code\User\globalStorage\saoudrizwan.claude-dev" -Recurse -Force -ErrorAction SilentlyContinue

# 6. Delete Windows Credential Manager entries and flush DNS
Write-Host "[6/6] Purging Windows Credentials and flushing DNS..." -ForegroundColor Cyan
cmdkey /list | Select-String "Target:" | ForEach-Object {
    $target = ($_ -split "Target:\s*")[1].Trim()
    if ($target -match "claude|anthropic") {
        cmdkey /delete:$target
    }
}
ipconfig /flushdns > $null

Write-Host "`n✓ Clean complete! The environment has been completely reset." -ForegroundColor Green
Write-Host "You can now safely log in to your fresh Claude account." -ForegroundColor Green
