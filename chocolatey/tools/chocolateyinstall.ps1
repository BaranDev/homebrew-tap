$ErrorActionPreference = 'Stop'

$download = @{
  PackageName    = $env:ChocolateyPackageName
  FileFullPath   = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) 'claude-launcher.exe'
  Url64bit       = 'https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.5/claude-launcher-x86_64-pc-windows-msvc.exe'
  Checksum64     = '5415080c0789554d5e73137d3e3a340ec4e32831c69fa88465e27661acfa2f08'
  ChecksumType64 = 'sha256'
}
Get-ChocolateyWebFile @download
