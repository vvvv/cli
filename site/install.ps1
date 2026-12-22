# Installs vvvv-cli, to work on vvvv patches from the command line, and a vvvv it works with.
#
#   irm https://vvvv.org/cli/install.ps1 | iex                                            (PowerShell)
#   powershell -ExecutionPolicy ByPass -c "irm https://vvvv.org/cli/install.ps1 | iex"    (cmd)
#
# vvvv-cli goes to %LOCALAPPDATA%\vvvv\bin, a folder only it writes, and that folder into the user's PATH. Nothing runs from
# a temporary folder. `vvvv-cli install` gets the newest vvvv this vvvv-cli works with. Windows on x64 or arm64.

& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'   # the progress bar of Windows PowerShell 5.1 slows a download down many times

    # The machine's architecture, also when this PowerShell runs emulated on arm64. Each has a build configuration of its own.
    $machine = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment').PROCESSOR_ARCHITECTURE
    $arch = if ($machine -eq 'ARM64') { 'arm64' } else { 'x64' }
    $configuration = if ($arch -eq 'arm64') { 'vvvv_gamma_BuildWinArm64' } else { 'vvvv_gamma_Build20225' }

    # Which vvvv-cli this line hands out: the newest successful build of the line that has it. When a release ships vvvv-cli,
    # this names the release instead.
    $source = "https://teamcity.vvvv.org/guestAuth/repository/download/$configuration/.lastSuccessful/vvvv-cli.exe?branch=ScriptAndCLI"

    $bin = Join-Path $env:LOCALAPPDATA 'vvvv\bin'
    $exe = Join-Path $bin 'vvvv-cli.exe'
    New-Item -ItemType Directory -Force $bin | Out-Null

    # Windows PowerShell 5.1 ignores HTTPS_PROXY, the proxy a sandbox gives its programs; vvvv-cli itself honours it.
    $proxy = if ($env:HTTPS_PROXY) { @{ Proxy = $env:HTTPS_PROXY } } else { @{} }

    Write-Host "Downloading vvvv-cli for $arch ..."
    # Downloaded beside its place and renamed when complete: a broken download never stands as vvvv-cli.exe.
    Invoke-WebRequest $source -OutFile "$exe.download" -UseBasicParsing @proxy
    # A vvvv-cli that runs (a command of another shell) cannot be overwritten, but it can be renamed: self-install removes it later.
    if (Test-Path $exe) { Move-Item $exe (Join-Path $bin "vvvv-cli.old-$([DateTime]::UtcNow.Ticks).exe") }
    Move-Item "$exe.download" $exe

    # vvvv-cli says what it does on stderr. With 'Stop', Windows PowerShell 5.1 turns each such line into a terminating error
    # when the caller captures the output (2>&1); its exit code says whether it worked.
    $ErrorActionPreference = 'Continue'
    & $exe install
    $installed = $LASTEXITCODE
    # Last: it puts vvvv-cli into the user's PATH and ends with one line: the version, the vvvv it works with, the commands to start with.
    & $exe self-install
    if ($LASTEXITCODE) { throw "vvvv-cli self-install failed ($LASTEXITCODE)." }
    # The user's PATH reaches only programs started from now on; this PowerShell, which ran the line, finds vvvv-cli at once.
    if (($env:Path -split ';') -notcontains $bin) { $env:Path = "$bin;$env:Path" }
    if ($installed) { throw "vvvv-cli is installed, but getting a vvvv failed ($installed): what vvvv-cli install said is above." }
}
