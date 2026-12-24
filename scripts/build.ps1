$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path -Parent $PSScriptRoot
Set-Location $ProjectRoot

$Target = 'x86_64-pc-windows-msvc'
if (-not (Get-Command cargo -ErrorAction SilentlyContinue) -or -not (Get-Command rustup -ErrorAction SilentlyContinue)) {
    throw 'Rust/Cargo was not found. Install Rust from https://rustup.rs/ and reopen PowerShell.'
}

rustup target add $Target
if ($LASTEXITCODE -ne 0) { throw 'Could not install the x86_64-pc-windows-msvc target.' }
cargo test --target $Target
if ($LASTEXITCODE -ne 0) { throw 'Rust tests failed.' }
cargo build --release --target $Target
if ($LASTEXITCODE -ne 0) { throw 'The release build failed.' }

$BuiltDll = Join-Path $ProjectRoot "target\$Target\release\JavaExecutor.dll"
if (-not (Test-Path $BuiltDll)) {
    throw "Build completed but the DLL was not found at $BuiltDll"
}

$DistDir = Join-Path $ProjectRoot 'dist\JavaExecutor'
New-Item -ItemType Directory -Force -Path $DistDir | Out-Null
Copy-Item -Force $BuiltDll (Join-Path $DistDir 'JavaExecutor.dll')
Write-Host "Built: $DistDir\JavaExecutor.dll" -ForegroundColor Green



$Target = 'i686-pc-windows-msvc'
if (-not (Get-Command cargo -ErrorAction SilentlyContinue) -or -not (Get-Command rustup -ErrorAction SilentlyContinue)) {
    throw 'Rust/Cargo was not found. Install Rust from https://rustup.rs/ and reopen PowerShell.'
}

rustup target add $Target
if ($LASTEXITCODE -ne 0) { throw 'Could not install the i686-pc-windows-msvc target.' }
cargo test --target $Target
if ($LASTEXITCODE -ne 0) { throw 'Rust tests failed.' }
cargo build --release --target $Target
if ($LASTEXITCODE -ne 0) { throw 'The release build failed.' }

$BuiltDll = Join-Path $ProjectRoot "target\$Target\release\JavaExecutor.dll"
if (-not (Test-Path $BuiltDll)) {
    throw "Build completed but the DLL was not found at $BuiltDll"
}

$DistDir = Join-Path $ProjectRoot 'dist\i686\JavaExecutor'
New-Item -ItemType Directory -Force -Path $DistDir | Out-Null
Copy-Item -Force $BuiltDll (Join-Path $DistDir 'JavaExecutor.dll')
Write-Host "Built: $DistDir\JavaExecutor.dll" -ForegroundColor Green



$Target = 'aarch64-pc-windows-msvc'
if (-not (Get-Command cargo -ErrorAction SilentlyContinue) -or -not (Get-Command rustup -ErrorAction SilentlyContinue)) {
    throw 'Rust/Cargo was not found. Install Rust from https://rustup.rs/ and reopen PowerShell.'
}

rustup target add $Target
if ($LASTEXITCODE -ne 0) { throw 'Could not install the aarch64-pc-windows-msvc target.' }
#JUST TESTABLE ON WINDOWS HOST WITH ARM64, probably could be extended to test that before execution, just disabled for now
#cargo test --target $Target 
#if ($LASTEXITCODE -ne 0) { throw 'Rust tests failed.' }
cargo build --release --target $Target
if ($LASTEXITCODE -ne 0) { throw 'The release build failed.' }

$BuiltDll = Join-Path $ProjectRoot "target\$Target\release\JavaExecutor.dll"
if (-not (Test-Path $BuiltDll)) {
    throw "Build completed but the DLL was not found at $BuiltDll"
}

$DistDir = Join-Path $ProjectRoot 'dist\aarch64\JavaExecutor'
New-Item -ItemType Directory -Force -Path $DistDir | Out-Null
Copy-Item -Force $BuiltDll (Join-Path $DistDir 'JavaExecutor.dll')
Write-Host "Built: $DistDir\JavaExecutor.dll" -ForegroundColor Green
