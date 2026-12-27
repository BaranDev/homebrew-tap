$ErrorActionPreference = 'Stop'

$download = @{
  PackageName    = $env:ChocolateyPackageName
  FileFullPath   = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) 'claude-launcher.exe'
  Url64bit       = 'https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.4/claude-launcher-x86_64-pc-windows-msvc.exe'
  Checksum64     = '7f7b9f36f1862d4379c9d5c79ef6266ab1fc7b4b77c682fe8d7cc219388f86be'
  ChecksumType64 = 'sha256'
}
Get-ChocolateyWebFile @download
