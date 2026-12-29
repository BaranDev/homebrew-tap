$ErrorActionPreference = 'Stop'

$download = @{
  PackageName    = $env:ChocolateyPackageName
  FileFullPath   = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) 'claude-launcher.exe'
  Url64bit       = 'https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.7/claude-launcher-x86_64-pc-windows-msvc.exe'
  Checksum64     = '54bc7d6a6c25a8ff75107bcce2714397503c1f01b5a5d8ace9ef4c0afcdcee90'
  ChecksumType64 = 'sha256'
}
Get-ChocolateyWebFile @download
