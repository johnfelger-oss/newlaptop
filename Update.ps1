#requires -Version 7.0
<# Updates AI Operations Center dependencies. #>
[CmdletBinding()]param()
Set-StrictMode -Version Latest
Get-ChildItem "$PSScriptRoot\Modules\*.psm1"|ForEach-Object{Import-Module $_.FullName -Force};Initialize-AOCEnvironment $PSScriptRoot;Invoke-AOCUpdate $PSScriptRoot
