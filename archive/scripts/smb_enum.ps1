# PowerShell SMB Enumeration Script
# Target: 103.94.188.37

$target = "103.94.188.37"

Write-Host "=" * 80
Write-Host "SMB ENUMERATION - Target: $target"
Write-Host "=" * 80
Write-Host ""

# Test SMB connectivity
Write-Host "[*] Testing SMB Ports..." -ForegroundColor Yellow
Write-Host "-" * 80

$port445 = Test-NetConnection -ComputerName $target -Port 445 -WarningAction SilentlyContinue
$port139 = Test-NetConnection -ComputerName $target -Port 139 -WarningAction SilentlyContinue

if ($port445.TcpTestSucceeded) {
    Write-Host "[+] Port 445 (SMB) is OPEN" -ForegroundColor Green
} else {
    Write-Host "[-] Port 445 (SMB) is CLOSED" -ForegroundColor Red
}

if ($port139.TcpTestSucceeded) {
    Write-Host "[+] Port 139 (NetBIOS-SSN) is OPEN" -ForegroundColor Green
} else {
    Write-Host "[-] Port 139 (NetBIOS-SSN) is CLOSED" -ForegroundColor Red
}

Write-Host ""
Write-Host "[*] Attempting to enumerate shares..." -ForegroundColor Yellow
Write-Host "-" * 80

# Try to enumerate shares (may require credentials)
try {
    $shares = Get-SmbShare -CimSession $target -ErrorAction Stop
    Write-Host "[+] Shares found:" -ForegroundColor Green
    $shares | Format-Table Name, Path, Description -AutoSize
} catch {
    Write-Host "[-] Could not enumerate shares: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "[!] This may require credentials or the target may block anonymous enumeration" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[*] Attempting NetBIOS name resolution..." -ForegroundColor Yellow
Write-Host "-" * 80

try {
    $hostname = [System.Net.Dns]::GetHostEntry($target).HostName
    Write-Host "[+] Hostname resolved: $hostname" -ForegroundColor Green
} catch {
    Write-Host "[-] Could not resolve hostname: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "=" * 80
Write-Host "FINDINGS SUMMARY"
Write-Host "=" * 80
Write-Host ""
Write-Host "Open Ports:"
if ($port445.TcpTestSucceeded) { Write-Host "  [+] 445/tcp - SMB" -ForegroundColor Green }
if ($port139.TcpTestSucceeded) { Write-Host "  [+] 139/tcp - NetBIOS-SSN" -ForegroundColor Green }
Write-Host ""
Write-Host "Security Concerns:"
Write-Host "  [!] SMB exposed to internet - HIGH RISK" -ForegroundColor Red
Write-Host "  [!] Potential for SMB enumeration attacks" -ForegroundColor Yellow
Write-Host "  [!] Possible null session vulnerabilities" -ForegroundColor Yellow
Write-Host "  [!] Risk of SMB relay attacks" -ForegroundColor Yellow
Write-Host ""
Write-Host "=" * 80
