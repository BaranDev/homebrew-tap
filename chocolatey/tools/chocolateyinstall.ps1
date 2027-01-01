$ErrorActionPreference = 'Stop'

$download = @{
  PackageName    = $env:ChocolateyPackageName
  FileFullPath   = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) 'claude-launcher.exe'
  Url64bit       = 'https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.10/claude-launcher-x86_64-pc-windows-msvc.exe'
  Checksum64     = 'eeccb9e9afccc1bf8ec5694b77dd2572309b82347c177f1a9045e7ce6f50b8e5'
  ChecksumType64 = 'sha256'
}
Get-ChocolateyWebFile @download
