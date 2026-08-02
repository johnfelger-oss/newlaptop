#requires -Version 7.0
<# AI Operations Center bootstrap. #>
[CmdletBinding()] param()
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
try {
  Get-ChildItem "$PSScriptRoot\Modules\*.psm1"|Sort-Object Name|ForEach-Object{Import-Module $_.FullName -Force}
  Initialize-AOCEnvironment $PSScriptRoot
  Write-AOCLog 'Application started.'
  Start-AOCConsole $PSScriptRoot
} catch { try{Write-AOCLog $_.Exception.Message Error}catch{}; Write-Host "✖ Startup failed: $($_.Exception.Message)" -ForegroundColor Red; Read-Host 'Press Enter' }
