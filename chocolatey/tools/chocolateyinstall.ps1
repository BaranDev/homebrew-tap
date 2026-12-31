$ErrorActionPreference = 'Stop'

$download = @{
  PackageName    = $env:ChocolateyPackageName
  FileFullPath   = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) 'claude-launcher.exe'
  Url64bit       = 'https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.8/claude-launcher-x86_64-pc-windows-msvc.exe'
  Checksum64     = '6035ca6bb14bcf1f6de155d91b79a636b6c1a2ddca89d037d0cfc343dea234e6'
  ChecksumType64 = 'sha256'
}
Get-ChocolateyWebFile @download
