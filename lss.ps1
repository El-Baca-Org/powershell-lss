# PowerShell Profiline eklenecek fonksiyon
# Kullanım: lss (list with sizes)

function Get-LssFolderSize {
    param(
        [string]$Path,
        [switch]$IncludeHidden
    )
    [long]$size = 0
    try {
        $dirInfo = [System.IO.DirectoryInfo]::new($Path)
        $stack = [System.Collections.Generic.Stack[System.IO.DirectoryInfo]]::new()
        $stack.Push($dirInfo)

        while ($stack.Count -gt 0) {
            $currentDir = $stack.Pop()

            # Skip reparse points to avoid infinite loops
            if ($currentDir.Attributes.HasFlag([System.IO.FileAttributes]::ReparsePoint)) {
                continue
            }

            try {
                $files = $currentDir.EnumerateFiles()
                foreach ($file in $files) {
                    # Skip hidden files if not included
                    if (-not $IncludeHidden -and $file.Attributes.HasFlag([System.IO.FileAttributes]::Hidden)) {
                        continue
                    }
                    $size += $file.Length
                }

                $subDirs = $currentDir.EnumerateDirectories()
                foreach ($subDir in $subDirs) {
                    # Skip hidden directories if not included
                    if (-not $IncludeHidden -and $subDir.Attributes.HasFlag([System.IO.FileAttributes]::Hidden)) {
                        continue
                    }
                    $stack.Push($subDir)
                }
            }
            catch [System.UnauthorizedAccessException] {
                # Ignore access denied errors
            }
        }
    }
    catch {
        # Ignore other path errors
    }

    return $size
}

function Format-LssSize {
    param(
        [long]$Bytes
    )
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

function lss {
    param(
        [string]$Path = ".",
        [switch]$All  # -All parametresi gizli dosyaları da gösterir
    )

    # Önce boyutları hesapla
    $items = Get-ChildItem -Path $Path -Force:$All -ErrorAction SilentlyContinue
    
    $itemsWithSize = [System.Collections.Generic.List[PSCustomObject]]::new()
    foreach ($item in $items) {
        if ($item.PSIsContainer) {
            $size = Get-LssFolderSize -Path $item.FullName -IncludeHidden:$All
            $itemsWithSize.Add([PSCustomObject]@{
                Item = $item
                Size = $size
                IsFolder = $true
            })
        }
        else {
            $itemsWithSize.Add([PSCustomObject]@{
                Item = $item
                Size = $item.Length
                IsFolder = $false
            })
        }
    }

    # Önce klasörler (büyükten küçüğe), sonra dosyalar (büyükten küçüğe)
    $sorted = $itemsWithSize | Sort-Object @{Expression={$_.IsFolder}; Descending=$true}, @{Expression={$_.Size}; Descending=$true}

    # Resolve absolute path for directory display
    $resolvedPath = (Resolve-Path -Path $Path -ErrorAction SilentlyContinue).Path
    if (-not $resolvedPath) { $resolvedPath = $Path }

    Write-Host "`nDizin: $resolvedPath" -ForegroundColor Cyan
    Write-Host ("="*80) -ForegroundColor Cyan
    Write-Host ("{0,-8} {1,-50} {2,15}" -f "TIP", "ISIM", "BOYUT") -ForegroundColor Cyan
    Write-Host ("="*80) -ForegroundColor Cyan

    foreach ($entry in $sorted) {
        $formattedSize = Format-LssSize -Bytes $entry.Size
        $displayName = $entry.Item.Name
        if ($displayName.Length -gt 48) {
            $displayName = $displayName.Substring(0, 45) + "..."
        }

        if ($entry.IsFolder) {
            Write-Host ("{0,-8} {1,-50} {2,15}" -f "📁 KLS", $displayName, $formattedSize) -ForegroundColor Yellow
        }
        else {
            Write-Host ("{0,-8} {1,-50} {2,15}" -f "📄 DSY", $displayName, $formattedSize) -ForegroundColor Green
        }
    }
    Write-Host ("="*80 + "`n") -ForegroundColor Cyan
}