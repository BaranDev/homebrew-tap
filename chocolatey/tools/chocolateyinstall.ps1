$ErrorActionPreference = 'Stop'

$download = @{
  PackageName    = $env:ChocolateyPackageName
  FileFullPath   = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) 'claude-launcher.exe'
  Url64bit       = 'https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.9/claude-launcher-x86_64-pc-windows-msvc.exe'
  Checksum64     = '6ae1a552a5122584e1c1233a2b33cd902d4fd4a5807328886e8f1c6205a6cfd0'
  ChecksumType64 = 'sha256'
}
Get-ChocolateyWebFile @download
