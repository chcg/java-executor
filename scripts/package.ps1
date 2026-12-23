param(
    [Parameter(Mandatory = $true)]
    [string]$RepositoryUrl,
    [string]$Version = '1.0.2'
)

if ($RepositoryUrl -notmatch '^https://github\.com/[^/]+/[^/]+/?$') {
    throw 'RepositoryUrl must be a GitHub repository URL, for example https://github.com/its-xths/java-executor.'
}
if ($Version -notmatch '^\d+\.\d+\.\d+$') {
    throw 'Version must use the MAJOR.MINOR.PATCH format.'
}

$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$Dll = Join-Path $ProjectRoot 'dist\JavaExecutor\JavaExecutor.dll'
if (-not (Test-Path $Dll)) {
    throw 'JavaExecutor.dll was not found. Run .\scripts\build.ps1 first.'
}

$ExpectedBinaryVersion = '{0}.0' -f $Version
$ActualBinaryVersion = (Get-Item $Dll).VersionInfo.FileVersion
if ($ActualBinaryVersion -ne $ExpectedBinaryVersion) {
    throw "DLL version $ActualBinaryVersion does not match the requested Plugin List version $ExpectedBinaryVersion. Rebuild after updating Cargo.toml."
}

$PackageRoot = Join-Path $ProjectRoot 'dist\release'
New-Item -ItemType Directory -Force -Path $PackageRoot | Out-Null
$ZipName = "JavaExecutor-v$Version-x64.zip"
$ZipPath = Join-Path $ProjectRoot "dist\$ZipName"
if (Test-Path (Join-Path $PackageRoot 'JavaExecutor.dll')) { Remove-Item -Force (Join-Path $PackageRoot 'JavaExecutor.dll') }
Copy-Item -Force $Dll (Join-Path $PackageRoot 'JavaExecutor.dll')
if (Test-Path $ZipPath) { Remove-Item -Force $ZipPath }
Push-Location $PackageRoot
try {
    Compress-Archive -Path 'JavaExecutor.dll' -DestinationPath $ZipPath -CompressionLevel Optimal
} finally {
    Pop-Location
}
$Hash = (Get-FileHash -Path $ZipPath -Algorithm SHA256).Hash.ToLowerInvariant()
$HashPath = "$ZipPath.sha256"
[System.IO.File]::WriteAllText($HashPath, "$Hash  $ZipName`n", [System.Text.UTF8Encoding]::new($false))
$ReleaseUrl = "$($RepositoryUrl.TrimEnd('/'))/releases/download/v$Version/$ZipName"
$Entry = [ordered]@{
    'folder-name' = 'JavaExecutor'
    'display-name' = 'Java Executor'
    'version' = $Version
    'npp-compatible-versions' = '[8.4.3,]'
    'id' = $Hash
    'repository' = $ReleaseUrl
    'description' = 'Compile and run Java source files directly from Notepad++. Includes a native dockable console, interactive standard input, JDK configuration, launch arguments, Java templates, and automatic light/dark theme support.'
    'author' = 'its-xths'
    'homepage' = $RepositoryUrl.TrimEnd('/')
}
$EntryPath = Join-Path $ProjectRoot 'dist\nppPluginList-entry-x64.json'
$Json = $Entry | ConvertTo-Json -Depth 5
[System.IO.File]::WriteAllText($EntryPath, $Json, [System.Text.UTF8Encoding]::new($false))
Write-Host "Package: $ZipPath" -ForegroundColor Green
Write-Host "SHA-256: $Hash" -ForegroundColor Cyan
Write-Host "Checksum: $HashPath" -ForegroundColor Green
Write-Host "Plugin List entry: $EntryPath" -ForegroundColor Green
