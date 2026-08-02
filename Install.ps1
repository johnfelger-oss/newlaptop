#requires -Version 7.0
<# Installs and verifies AI Operations Center. #>
[CmdletBinding()]param([switch]$NoShortcut)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop';$root=$PSScriptRoot
try {
 Import-Module "$root\Modules\Utilities.psm1" -Force; Initialize-AOCEnvironment $root
 Write-Host 'AI Operations Center Installer' -ForegroundColor Cyan
 foreach($tool in 'ollama','git','winget','code'){$ok=[bool](Get-Command $tool -ErrorAction SilentlyContinue);Write-Host "$(if($ok){'✔'}else{'⚠'}) $tool" -ForegroundColor $(if($ok){'Green'}else{'Yellow'})}
 if(!$NoShortcut){$shell=New-Object -ComObject WScript.Shell;$link=$shell.CreateShortcut("$([Environment]::GetFolderPath('Desktop'))\AI Operations Center.lnk");$link.TargetPath=(Get-Command pwsh).Source;$link.Arguments="-NoProfile -File `"$root\Start-AI-Operations-Center.ps1`"";$link.WorkingDirectory=$root;$link.Save()}
 Write-AOCLog 'Installation completed.';Write-Host '✔ Installation complete.' -ForegroundColor Green
} catch {Write-Host "✖ Installation failed: $($_.Exception.Message)" -ForegroundColor Red;exit 1}
