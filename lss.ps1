# PowerShell Profiline eklenecek fonksiyon
# Kullanım: lss (list with sizes)

function lss {
    param(
        [string]$Path = ".",
        [switch]$All  # -All parametresi gizli dosyaları da gösterir
    )
    
    function Get-FolderSize {
        param($Path, $IncludeHidden)
        if ($IncludeHidden) {
            $size = (Get-ChildItem -Path $Path -Recurse -File -Force -ErrorAction SilentlyContinue | 
                     Measure-Object -Property Length -Sum).Sum
        }
        else {
            $size = (Get-ChildItem -Path $Path -Recurse -File -ErrorAction SilentlyContinue | 
                     Measure-Object -Property Length -Sum).Sum
        }
        if ($null -eq $size) { $size = 0 }
        return $size
    }

    function Format-Size {
        param($Bytes)
        if ($Bytes -ge 1GB) {
            return "{0:N2} GB" -f ($Bytes / 1GB)
        }
        elseif ($Bytes -ge 1MB) {
            return "{0:N2} MB" -f ($Bytes / 1MB)
        }
        elseif ($Bytes -ge 1KB) {
            return "{0:N2} KB" -f ($Bytes / 1KB)
        }
        else {
            return "{0} Bytes" -f $Bytes
        }
    }

    # Önce boyutları hesapla
    if ($All) {
        $items = Get-ChildItem -Path $Path -Force
    }
    else {
        $items = Get-ChildItem -Path $Path
    }
    
    $itemsWithSize = $items | ForEach-Object {
        if ($_.PSIsContainer) {
            $size = Get-FolderSize -Path $_.FullName -IncludeHidden $All
            [PSCustomObject]@{
                Item = $_
                Size = $size
                IsFolder = $true
            }
        }
        else {
            [PSCustomObject]@{
                Item = $_
                Size = $_.Length
                IsFolder = $false
            }
        }
    }

    # Önce klasörler (büyükten küçüğe), sonra dosyalar (büyükten küçüğe)
    $sorted = $itemsWithSize | Sort-Object @{Expression={$_.IsFolder}; Descending=$true}, @{Expression={$_.Size}; Descending=$true}

    Write-Host "`nDizin: $((Get-Location).Path)" -ForegroundColor Cyan
    Write-Host ("="*80) -ForegroundColor Cyan
    Write-Host ("{0,-8} {1,-50} {2,15}" -f "TIP", "ISIM", "BOYUT") -ForegroundColor Cyan
    Write-Host ("="*80) -ForegroundColor Cyan

    foreach ($entry in $sorted) {
        $formattedSize = Format-Size -Bytes $entry.Size
        if ($entry.IsFolder) {
            Write-Host ("{0,-8} {1,-50} {2,15}" -f "KLASOR", $entry.Item.Name, $formattedSize) -ForegroundColor Yellow
        }
        else {
            Write-Host ("{0,-8} {1,-50} {2,15}" -f "DOSYA", $entry.Item.Name, $formattedSize) -ForegroundColor Green
        }
    }
    Write-Host ("="*80 + "`n") -ForegroundColor Cyan
}