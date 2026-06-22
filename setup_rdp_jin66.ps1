# jin66 PC - リモートデスクトップ有効化スクリプト
# 管理者権限で実行してください（右クリック → 管理者として実行）

Write-Host "=== jin66 リモートデスクトップ設定 ===" -ForegroundColor Cyan

# リモートデスクトップを有効化
Set-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -name "fDenyTSConnections" -Value 0
Write-Host "[OK] リモートデスクトップを有効化しました" -ForegroundColor Green

# NLA（ネットワークレベル認証）を有効化
Set-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp' -name "UserAuthentication" -Value 1
Write-Host "[OK] NLA認証を有効化しました" -ForegroundColor Green

# Windowsファイアウォールでリモートデスクトップを許可
Enable-NetFirewallRule -DisplayGroup "Remote Desktop"
Write-Host "[OK] ファイアウォールルールを有効化しました" -ForegroundColor Green

# リモートデスクトップサービスを自動起動に設定
Set-Service -Name TermService -StartupType Automatic
Start-Service -Name TermService
Write-Host "[OK] リモートデスクトップサービスを開始しました" -ForegroundColor Green

# このPCのIPアドレスを表示
Write-Host ""
Write-Host "=== このPCのIPアドレス ===" -ForegroundColor Cyan
$ips = Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -ne "127.0.0.1" }
foreach ($ip in $ips) {
    Write-Host ("  インターフェース: {0}" -f $ip.InterfaceAlias) -ForegroundColor Yellow
    Write-Host ("  IPアドレス:       {0}" -f $ip.IPAddress) -ForegroundColor Yellow
    Write-Host ""
}

# コンピューター名を表示
Write-Host "=== コンピューター名 ===" -ForegroundColor Cyan
Write-Host ("  コンピューター名: {0}" -f $env:COMPUTERNAME) -ForegroundColor Yellow

Write-Host ""
Write-Host "設定完了！上記のIPアドレスを使って接続してください。" -ForegroundColor Green
Write-Host "接続先から: スタート → リモートデスクトップ接続 → IPアドレスを入力" -ForegroundColor White
Write-Host ""
Write-Host "※ 同じWi-Fiネットワーク内でのみ接続できます。" -ForegroundColor Gray
Write-Host "※ 外部（インターネット経由）から接続する場合は Tailscale の利用を推奨します。" -ForegroundColor Gray
