param(
    [Parameter(Mandatory = $true)][string]$Source
)

# Build a single C / C++ file with gcc / g++.
# -fexec-charset=GBK makes the program print GBK bytes, which matches the
# default code page (936) of Chinese Windows consoles.

$ErrorActionPreference = "Continue"

$gcc = (Get-Command gcc -ErrorAction SilentlyContinue).Source
if (-not $gcc) {
    $gcc = "C:\Users\Lenovo\msys64\ucrt64\bin\gcc.exe"
}
if (-not (Test-Path $gcc)) {
    Write-Error "gcc not found. Reinstall MSYS2 or check PATH."
    exit 1
}

# cc1.exe lives in another directory and needs the DLLs in bin/, so make sure
# the compiler's own bin directory is on PATH.
$binDir = Split-Path -Parent $gcc
if ($env:Path -notlike "*$binDir*") {
    $env:Path = "$binDir;$env:Path"
}

# A previously started instance locks the .exe, so gcc cannot overwrite it.
$procName = [System.IO.Path]::GetFileNameWithoutExtension($Source)
foreach ($p in (Get-Process -Name $procName -ErrorAction SilentlyContinue)) {
    $p.Kill()
    $null = $p.WaitForExit(3000)
}
Start-Sleep -Milliseconds 200

$exe = [System.IO.Path]::ChangeExtension($Source, ".exe")

# ld.exe cannot write into a directory whose name contains non-ASCII characters
# (e.g. 练习), it reports "cannot open output file ... No such file or directory".
# So always link to a temporary ASCII path, then move the result with PowerShell.
$tmpExe = Join-Path $env:TEMP ("cbuild_" + [guid]::NewGuid().ToString("N") + ".exe")

$ext = [System.IO.Path]::GetExtension($Source).ToLower()

if ($ext -eq ".cc" -or $ext -eq ".cpp" -or $ext -eq ".cxx" -or $ext -eq ".c++") {
    $gxx = Join-Path $binDir "g++.exe"
    & $gxx -g -Wall -Wextra -std=c++20 -fexec-charset=GBK $Source -o $tmpExe
}
else {
    & $gcc -g -Wall -Wextra -std=c17 -fexec-charset=GBK $Source -o $tmpExe
}

$rc = $LASTEXITCODE

if ($rc -eq 0) {
    Copy-Item -LiteralPath $tmpExe -Destination $exe -Force
    Remove-Item -LiteralPath $tmpExe -Force -ErrorAction SilentlyContinue
}
else {
    Remove-Item -LiteralPath $tmpExe -Force -ErrorAction SilentlyContinue
}

exit $rc
