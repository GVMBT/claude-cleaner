# =========================================================
# HARD RESET: Полная зачистка всех следов Claude Code, 
# Desktop (MSIX), IDE (VS Code, Cursor, Windsurf), 
# NativeMessagingHosts браузеров и системных токенов Windows
# PVNDORA Services: https://t.me/pvndora_vpn_bot
# =========================================================
Write-Host Starting comprehensive Claude environment cleanup... -ForegroundColor Yellow

# 1. Kill all related background processes
Write-Host [1/8] Stopping background processes... -ForegroundColor Cyan
Get-Process -Name claude*, Claude*, node, cursor*, windsurf* -ErrorAction SilentlyContinue | Stop-Process -Force

# 2. Uninstall Windows MSIX Packages (Claude Desktop Windows App)
Write-Host [2/8] Removing Windows MSIX app packages... -ForegroundColor Cyan
Get-AppxPackage -Name *Claude* -ErrorAction SilentlyContinue | Remove-AppxPackage -ErrorAction SilentlyContinue

# 3. Remove npm CLI packages, binaries and shims
Write-Host [3/8] Removing Claude CLI binaries and npm shims... -ForegroundColor Cyan
npm uninstall -g @anthropic-ai/claude-code 2>
Remove-Item -Path C:\Users\GVMBT\AppData\Roaming\npm\claude* -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Roaming\npm\node_modules\@anthropic-ai -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Local\Programs\Claude -Recurse -Force -ErrorAction SilentlyContinue

# 4. Wipe Claude Code configs, credentials and temporary files
Write-Host [4/8] Purging Claude Code sessions, credentials and temporary caches... -ForegroundColor Cyan
Remove-Item -Path C:\Users\GVMBT\.claude -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\.claude.json* -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Local\claude* -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Local\claude-cli-nodejs -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path D:\Temp\claude* -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path D:\Temp\anthropic* -Recurse -Force -ErrorAction SilentlyContinue
if (Test-Path D:\Temp\claude) {
    Remove-Item -Path D:\Temp\claude -Recurse -Force -ErrorAction SilentlyContinue
}

# 5. Wipe Claude Desktop app data & Native Messaging bridge directory
Write-Host [5/8] Purging Claude Desktop data (vm_bundles) & Claude Code app data... -ForegroundColor Cyan
Remove-Item -Path C:\Users\GVMBT\AppData\Roaming\Claude -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Roaming\Claude Code -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Roaming\Claude-3p -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Local\Claude -Recurse -Force -ErrorAction SilentlyContinue

# 6. Remove NativeMessagingHosts registry keys from all browsers
Write-Host [6/8] Removing NativeMessagingHosts browser registry bindings... -ForegroundColor Cyan
 = @('Google\Chrome', 'Microsoft\Edge', 'Chromium', 'BraveSoftware\Brave-Browser')
foreach ( in ) {
    Remove-Item HKCU:\Software\\NativeMessagingHosts\com.anthropic.* -Recurse -Force -ErrorAction SilentlyContinue
}

# 7. Clear IDE extension storage and physical extension packages
Write-Host [7/8] Purging IDE extensions and globalStorage (VS Code, Cursor, Windsurf)... -ForegroundColor Cyan
 = @(Code, Code - Insiders, Cursor, Windsurf, VSCodium)
foreach ( in ) {
     = C:\Users\GVMBT\AppData\Roaming\\User\globalStorage
    if (Test-Path ) {
        Remove-Item -Path \*claude* -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item -Path \anthropic.claude-code -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item -Path \saoudrizwan.claude-dev -Recurse -Force -ErrorAction SilentlyContinue
    }
}
Remove-Item -Path C:\Users\GVMBT\.vscode\extensions\anthropic.claude-code* -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\.cursor\extensions\anthropic.claude-code* -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\.windsurf\extensions\anthropic.claude-code* -Recurse -Force -ErrorAction SilentlyContinue

# 8. Delete Windows Credential Manager entries and flush DNS
Write-Host [8/8] Purging Windows Credentials and flushing DNS... -ForegroundColor Cyan
cmdkey /list | Select-String Target: | ForEach-Object {
     = ( -split Target:\s*)[1].Trim()
    if ( -match claude|anthropic) {
        cmdkey /delete:
    }
}
ipconfig /flushdns > 

Write-Host 
✓ Cleanup complete! All device fingerprints and session tokens have been purged. -ForegroundColor Green
Write-Host The system is ready for clean proxy setup and fresh account onboarding. -ForegroundColor Green