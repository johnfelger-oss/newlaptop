Set-StrictMode -Version Latest
function Write-AOCBanner { <# Renders the centered dashboard banner. #> [CmdletBinding()]param([string]$Title='AI OPERATIONS CENTER',[string]$Subtitle='Unified Local AI Management Console')$width=78;$line='═'*($width-2);Write-Host "╔$line╗" -ForegroundColor Cyan;foreach($text in $Title,$Subtitle){Write-Host ('║'+$text.PadLeft([int](($width-2+$text.Length)/2)).PadRight($width-2)+'║') -ForegroundColor Cyan};Write-Host "╚$line╝" -ForegroundColor Cyan }
function Write-AOCReady { <# Renders a green readiness banner. #> [CmdletBinding()]param()Write-Host "`n╔══════════════════════════╗`n║       ✔  R E A D Y       ║`n╚══════════════════════════╝" -ForegroundColor Green }
Export-ModuleMember -Function Write-AOCBanner,Write-AOCReady
