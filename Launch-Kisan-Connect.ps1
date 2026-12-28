param(
  [int]$Port = 8080
)

$Root = $PSScriptRoot
$PortInUse = $false
try {
  $Client = New-Object System.Net.Sockets.TcpClient
  $Client.Connect("127.0.0.1", $Port)
  $Client.Close()
  $PortInUse = $true
} catch {
  $PortInUse = $false
}

if (-not $PortInUse) {
  Start-Process -FilePath "powershell.exe" -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$Root\start-app.ps1`" -Port $Port" -WindowStyle Minimized
  Start-Sleep -Seconds 2
}

$EdgePaths = @(
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "${env:ProgramFiles}\Microsoft\Edge\Application\msedge.exe"
)
$Edge = $EdgePaths | Where-Object { Test-Path $_ } | Select-Object -First 1

$Url = "http://127.0.0.1:$Port/"
if ($Edge) {
  Start-Process -FilePath $Edge -ArgumentList "--app=$Url --window-size=430,860"
} else {
  Start-Process $Url
}
