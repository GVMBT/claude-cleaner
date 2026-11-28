# =========================================================
# HARD RESET: Полная зачистка всех следов Claude Code, 
# Desktop, IDE (VS Code, Cursor, Windsurf) и токенов Windows
# PVNDORA Services: https://t.me/pvndora_vpn_bot
# =========================================================
Write-Host Starting Claude Code, Desktop and IDE environment cleanup... -ForegroundColor Yellow

# 1. Kill all related processes
Write-Host [1/6] Stopping background processes... -ForegroundColor Cyan
Get-Process -Name claude*, Claude*, node, cursor*, windsurf* -ErrorAction SilentlyContinue | Stop-Process -Force

# 2. Remove npm CLI packages and binaries
Write-Host [2/6] Removing Claude CLI binaries and shims... -ForegroundColor Cyan
npm uninstall -g @anthropic-ai/claude-code 2>
Remove-Item -Path C:\Users\GVMBT\AppData\Roaming\npm\claude* -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Roaming\npm\node_modules\@anthropic-ai -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Local\Programs\Claude -Recurse -Force -ErrorAction SilentlyContinue

# 3. Wipe Claude Code config, credentials, state, and history
Write-Host [3/6] Purging all Claude Code sessions, credentials and cache... -ForegroundColor Cyan
Remove-Item -Path C:\Users\GVMBT\.claude -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\.claude.json* -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Local\claude* -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Local\claude-cli-nodejs -Recurse -Force -ErrorAction SilentlyContinue

# 4. Wipe Claude Desktop & 3rd-party cache and state
Write-Host [4/6] Purging Claude Desktop application data... -ForegroundColor Cyan
Remove-Item -Path C:\Users\GVMBT\AppData\Roaming\Claude -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Roaming\Claude-3p -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path C:\Users\GVMBT\AppData\Local\Claude -Recurse -Force -ErrorAction SilentlyContinue

# 5. Clear IDE extension storage (VS Code, Insiders, Cursor, Windsurf, VSCodium)
Write-Host [5/6] Clearing IDE extension credentials and globalStorage... -ForegroundColor Cyan
 = @(Code, Code - Insiders, Cursor, Windsurf, VSCodium)
foreach ( in ) {
     = C:\Users\GVMBT\AppData\Roaming\\User\globalStorage
    if (Test-Path ) {
        Remove-Item -Path \*claude* -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item -Path \anthropic.claude-code -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item -Path \saoudrizwan.claude-dev -Recurse -Force -ErrorAction SilentlyContinue
    }
}

# 6. Delete Windows Credential Manager entries and flush DNS
Write-Host [6/6] Purging Windows Credentials and flushing DNS... -ForegroundColor Cyan
cmdkey /list | Select-String Target: | ForEach-Object {
     = ( -split Target:\s*)[1].Trim()
    if ( -match claude|anthropic) {
        cmdkey /delete:
    }
}
ipconfig /flushdns > 

Write-Host 
✓ Clean complete! The environment has been completely reset. -ForegroundColor Green
Write-Host You can now safely log in to your fresh Claude account. -ForegroundColor Green