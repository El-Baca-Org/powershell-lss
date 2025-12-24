# PowerShell Folder Size Viewer (lss) - Otomatik Kurulum Scripti

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "PowerShell Folder Size Viewer (lss)" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Profil dosyasının var olup olmadığını kontrol et
if (-not (Test-Path $PROFILE)) {
    Write-Host "Profil dosyası bulunamadı, oluşturuluyor..." -ForegroundColor Yellow
    New-Item -Path $PROFILE -ItemType File -Force | Out-Null
}

# lss fonksiyonunu indir
Write-Host "lss fonksiyonu indiriliyor..." -ForegroundColor Yellow
$lssContent = (New-Object System.Net.WebClient).DownloadString('https://raw.githubusercontent.com/KULLANICI_ADINIZ/powershell-lss/main/lss.ps1')

# Mevcut profil içeriğini oku
$profileContent = Get-Content $PROFILE -Raw -ErrorAction SilentlyContinue

# lss fonksiyonu zaten yüklü mü kontrol et
if ($profileContent -match "function lss") {
    Write-Host "`nlss fonksiyonu zaten yüklü!" -ForegroundColor Green
    $response = Read-Host "`nGüncellemek ister misiniz? (E/H)"
    
    if ($response -eq "E" -or $response -eq "e") {
        # Eski lss fonksiyonunu kaldır
        $profileContent = $profileContent -replace "(?ms)# PowerShell Profiline.*?^}", ""
        $profileContent = $profileContent.Trim()
        
        # Yeni fonksiyonu ekle
        $newContent = $profileContent + "`n`n" + $lssContent
        Set-Content -Path $PROFILE -Value $newContent
        
        Write-Host "`n✓ lss fonksiyonu güncellendi!" -ForegroundColor Green
    }
    else {
        Write-Host "`nKurulum iptal edildi." -ForegroundColor Yellow
        exit
    }
}
else {
    # Yeni kurulum
    Add-Content -Path $PROFILE -Value "`n`n$lssContent"
    Write-Host "`n✓ lss fonksiyonu başarıyla kuruldu!" -ForegroundColor Green
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "Kurulum tamamlandı!" -ForegroundColor Green
Write-Host "========================================`n" -ForegroundColor Cyan

Write-Host "Kullanım:" -ForegroundColor Yellow
Write-Host "  1. PowerShell'i yeniden başlatın veya şunu çalıştırın:" -ForegroundColor White
Write-Host "     . `$PROFILE" -ForegroundColor Cyan
Write-Host "`n  2. Herhangi bir klasörde şunu yazın:" -ForegroundColor White
Write-Host "     lss" -ForegroundColor Cyan

Write-Host "`nProfili şimdi yüklemek ister misiniz? (E/H): " -ForegroundColor Yellow -NoNewline
$loadNow = Read-Host

if ($loadNow -eq "E" -or $loadNow -eq "e") {
    . $PROFILE
    Write-Host "`n✓ Profil yüklendi! Artık 'lss' komutunu kullanabilirsiniz." -ForegroundColor Green
}

Write-Host "`n"