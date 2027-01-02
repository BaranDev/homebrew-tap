$ErrorActionPreference = 'Stop'

$download = @{
  PackageName    = $env:ChocolateyPackageName
  FileFullPath   = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) 'claude-launcher.exe'
  Url64bit       = 'https://github.com/BaranDev/claude-code-launcher/releases/download/v1.2.11/claude-launcher-x86_64-pc-windows-msvc.exe'
  Checksum64     = '17774c9ab00131434a1fd00c8cacd91c75b01c0f556630807112e8f82449962b'
  ChecksumType64 = 'sha256'
}
Get-ChocolateyWebFile @download
