param(
    [Parameter(Mandatory = $true)]
    [string]$NotepadPlusPlusPath
)

$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$SourceDll = Join-Path $ProjectRoot 'dist\JavaExecutor\JavaExecutor.dll'

if (-not (Test-Path $SourceDll)) {
    throw "Plugin DLL not found: $SourceDll. Run .\scripts\build.ps1 first."
}
if (-not (Test-Path (Join-Path $NotepadPlusPlusPath 'notepad++.exe'))) {
    throw "Notepad++ executable not found in: $NotepadPlusPlusPath"
}

$PluginDir = Join-Path $NotepadPlusPlusPath 'plugins\JavaExecutor'
New-Item -ItemType Directory -Force -Path $PluginDir | Out-Null
Copy-Item -Force $SourceDll (Join-Path $PluginDir 'JavaExecutor.dll')
Write-Host "Installed to: $PluginDir" -ForegroundColor Green
Write-Host 'Restart Notepad++ to load Java Executor.'
