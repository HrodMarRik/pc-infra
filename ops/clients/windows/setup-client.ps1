Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$baseDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$sshDir = Join-Path $env:USERPROFILE ".ssh"
$vpnDir = Join-Path $env:USERPROFILE "OpenVPN"

Write-Host "[1/3] Creation des dossiers..." -ForegroundColor Cyan
New-Item -ItemType Directory -Path $sshDir -Force | Out-Null
New-Item -ItemType Directory -Path $vpnDir -Force | Out-Null

Write-Host "[2/3] Copie template SSH..." -ForegroundColor Cyan
Copy-Item (Join-Path $baseDir "ssh_config") (Join-Path $sshDir "config") -Force

Write-Host "[3/3] Instructions VPN" -ForegroundColor Cyan
Write-Host "1) Installe OpenVPN Connect (Windows)." -ForegroundColor Yellow
Write-Host "2) Copie ton profil .ovpn dans $vpnDir" -ForegroundColor Yellow
Write-Host "3) Importe le profil dans OpenVPN Connect." -ForegroundColor Yellow
Write-Host "4) Connecte-toi, puis teste: ssh home-server" -ForegroundColor Yellow
