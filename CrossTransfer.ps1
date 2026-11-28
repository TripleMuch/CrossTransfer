# Created By A.Kadir EKE
# contact e-mail: abdulkadireke06@gmail.com
# instagram: @a.kadirep
# linkedin: https://www.linkedin.com/in/kadir-eke/
# CrossTransfer: iPad <-> Windows dosya aktarimi (SMB). Baslat.bat ile calistirin.
$ErrorActionPreference = 'Stop'

$Klasor    = 'C:\CrossTransfer'
$Paylasim  = 'iPad'
$Kullanici = 'ipadaktarim'
$KuralSmb  = 'iPadAktarim-SMB'
$KuralMdns = 'iPadAktarim-mDNS'

# Yonetici degilse yonetici olarak yeniden baslat
$kimlik = [Security.Principal.WindowsIdentity]::GetCurrent()
$yonetici = (New-Object Security.Principal.WindowsPrincipal($kimlik)).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $yonetici) {
    Start-Process powershell.exe -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

Write-Host "CrossTransfer" -ForegroundColor Green
Write-Host "Created By A.Kadir EKE" -ForegroundColor Cyan
Write-Host "contact e-mail: abdulkadireke06@gmail.com" -ForegroundColor Cyan
Write-Host "instagram: @a.kadirep" -ForegroundColor Cyan
Write-Host "linkedin: https://www.linkedin.com/in/kadir-eke/" -ForegroundColor Cyan
# Dil secimi / Language selection
do { $secim = Read-Host "Dil / Language  [1] Turkce  [2] English" } until ($secim -eq '1' -or $secim -eq '2')
$en = $secim -eq '2'
function M($turkce, $ingilizce) { if ($en) { $ingilizce } else { $turkce } }

try {
    # --- Ilk kurulum (yalnizca eksik olanlari yapar) ---
    if (-not (Get-LocalUser -Name $Kullanici -ErrorAction SilentlyContinue)) {
        Write-Host (M "Ilk kurulum: iPad'in kullanacagi hesap icin bir sifre belirleyin." "First-time setup: choose a password for the account the iPad will use.")
        $sifre = Read-Host (M "Sifre" "Password") -AsSecureString
        if ($sifre.Length -lt 8) { throw (M "Sifre en az 8 karakter olmali. Tekrar calistirin." "Password must be at least 8 characters. Run again.") }
        New-LocalUser -Name $Kullanici -Password $sifre -PasswordNeverExpires -Description "iPad dosya aktarimi" | Out-Null
    }
    # Standart "Users" grubu (SID ile: Turkce Windows'ta da calisir)
    try { Add-LocalGroupMember -SID 'S-1-5-32-545' -Member $Kullanici }
    catch { if ($_.FullyQualifiedErrorId -notlike 'MemberExists*') { throw } }

    # Hesabi Windows giris ekraninda gizle
    $anahtar = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon\SpecialAccounts\UserList'
    if (-not (Test-Path $anahtar)) { New-Item -Path $anahtar -Force | Out-Null }
    New-ItemProperty -Path $anahtar -Name $Kullanici -Value 0 -PropertyType DWord -Force | Out-Null

    # Eski surumden gecis: eski paylasimi kapat, klasoru dosyalariyla yeniden adlandir
    $eski = 'C:\iPadAktarim'
    if ((Test-Path $eski) -and -not (Test-Path $Klasor)) {
        $p = Get-SmbShare -Name $Paylasim -ErrorAction SilentlyContinue
        if ($p -and $p.Path -eq $eski) { Remove-SmbShare -Name $Paylasim -Force }
        Rename-Item -Path $eski -NewName (Split-Path $Klasor -Leaf)
    }
    if (-not (Test-Path $Klasor)) { New-Item -ItemType Directory -Path $Klasor | Out-Null }
    $hesap = "$env:COMPUTERNAME\$Kullanici"
    icacls $Klasor /grant "${hesap}:(OI)(CI)M" "*$($kimlik.User.Value):(OI)(CI)M" | Out-Null
    if ($LASTEXITCODE -ne 0) { throw (M "Klasor izinleri ayarlanamadi." "Could not set folder permissions.") }

    # --- Her calistirmada: paylasimi ac ---
    Set-Service -Name LanmanServer -StartupType Automatic
    Start-Service -Name LanmanServer

    $mevcut = Get-SmbShare -Name $Paylasim -ErrorAction SilentlyContinue
    if ($mevcut -and $mevcut.Path -ne $Klasor) {
        throw (M "'$Paylasim' adinda baska bir paylasim zaten var: $($mevcut.Path)" "Another share named '$Paylasim' already exists: $($mevcut.Path)")
    }
    if (-not $mevcut) {
        New-SmbShare -Name $Paylasim -Path $Klasor -ChangeAccess $hesap | Out-Null
    }

    # Guvenlik duvari: yalnizca ayni yerel agdaki cihazlara izin ver
    Get-NetFirewallRule -DisplayName $KuralSmb, $KuralMdns -ErrorAction SilentlyContinue | Remove-NetFirewallRule
    New-NetFirewallRule -DisplayName $KuralSmb -Direction Inbound -Action Allow -Protocol TCP `
        -LocalPort 445 -RemoteAddress LocalSubnet -Profile Any | Out-Null
    New-NetFirewallRule -DisplayName $KuralMdns -Direction Inbound -Action Allow -Protocol UDP `
        -LocalPort 5353 -RemoteAddress LocalSubnet -Profile Any | Out-Null

    $ad = "$($env:COMPUTERNAME.ToLowerInvariant()).local"
    $ipler = Get-NetIPAddress -AddressFamily IPv4 |
        Where-Object { $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' }

    Write-Host ""
    Write-Host (M "PAYLASIM ACIK" "SHARING IS ON") -ForegroundColor Green
    Write-Host (M "  iPad sunucu adresi : smb://$ad" "  iPad server address : smb://$ad")
    Write-Host (M "  Kullanici adi      : $Kullanici" "  Username            : $Kullanici")
    Write-Host (M "  Klasor             : $Klasor" "  Folder              : $Klasor")
    Write-Host ""
    Write-Host (M "Ad ile baglanamazsa denenebilecek IP adresleri:" "If the name does not work, try these IP addresses:")
    $ipler | ForEach-Object { Write-Host "  $($_.IPAddress)  ($($_.InterfaceAlias))" }
    Write-Host ""

    Start-Process explorer.exe $Klasor
    try {
        Read-Host (M "Isiniz bitince paylasimi kapatmak icin ENTER'a basin (pencereyi X ile kapatmayin)" "When finished, press ENTER to stop sharing (do not close the window with X)")
    }
    finally {
        Remove-SmbShare -Name $Paylasim -Force -ErrorAction SilentlyContinue
        Get-NetFirewallRule -DisplayName $KuralSmb, $KuralMdns -ErrorAction SilentlyContinue | Remove-NetFirewallRule
    }
}
catch {
    Write-Host ""
    Write-Host "$(M 'HATA' 'ERROR'): $($_.Exception.Message)" -ForegroundColor Red
    Read-Host (M "Kapatmak icin ENTER" "Press ENTER to close")
}
