$ErrorActionPreference = 'Stop'

$download = @{
  PackageName    = $env:ChocolateyPackageName
  FileFullPath   = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) 'claude-launcher.exe'
  Url64bit       = 'https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.6/claude-launcher-x86_64-pc-windows-msvc.exe'
  Checksum64     = 'ce9e43f250d69d2513e480b09c40c3bb10be1abad384126a52c123b2dfe9dd5c'
  ChecksumType64 = 'sha256'
}
Get-ChocolateyWebFile @download
