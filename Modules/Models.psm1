Set-StrictMode -Version Latest
function Get-AOCModels { <# Returns Ollama's installed-model table. #> [CmdletBinding()]param()$exe=Get-AOCOllamaPath;if($exe){&$exe list}else{throw 'Ollama not found.'} }
function Show-AOCModels { <# Displays models and local model-store usage. #> [CmdletBinding()]param()Write-Host "`nOLLAMA MODELS" -ForegroundColor Cyan;Get-AOCModels|Out-Host;$directory="$env:USERPROFILE\.ollama\models";if(Test-Path $directory){$bytes=(Get-ChildItem $directory -File -Recurse -ErrorAction SilentlyContinue|Measure-Object Length -Sum).Sum;Write-Host ('Disk usage: {0:N2} GB'-f($bytes/1GB)) -ForegroundColor Yellow} }
function Install-AOCModel { <# Downloads an Ollama model. #> [CmdletBinding()]param([Parameter(Mandatory)][string]$Name)$exe=Get-AOCOllamaPath;if(!$exe){throw 'Ollama not found.'};&$exe pull $Name;if($LASTEXITCODE){throw "Download failed with exit code $LASTEXITCODE."} }
function Remove-AOCModel { <# Removes an Ollama model. #> [CmdletBinding()]param([Parameter(Mandatory)][string]$Name)$exe=Get-AOCOllamaPath;if(!$exe){throw 'Ollama not found.'};&$exe rm $Name }
function Update-AOCModels { <# Pulls the latest version of every installed model. #> [CmdletBinding()]param()@(Get-AOCModels)|Select-Object -Skip 1|ForEach-Object{$name=($_-split'\s+')[0];if($name){Install-AOCModel $name}} }
Export-ModuleMember -Function *-AOC*
