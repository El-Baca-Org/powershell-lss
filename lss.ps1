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
    $culture = [System.Globalization.CultureInfo]::InvariantCulture
    if ($Bytes -ge 1GB) {
        return [string]::Format($culture, "{0:N2} GB", $Bytes / 1GB)
    }
    elseif ($Bytes -ge 1MB) {
        return [string]::Format($culture, "{0:N2} MB", $Bytes / 1MB)
    }
    elseif ($Bytes -ge 1KB) {
        return [string]::Format($culture, "{0:N2} KB", $Bytes / 1KB)
    }
    else {
        return [string]::Format($culture, "{0} Bytes", $Bytes)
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

    Write-Host "`nDirectory: $resolvedPath" -ForegroundColor Cyan
    Write-Host ("="*80) -ForegroundColor DarkGray
    Write-Host ("{0,-8} {1,-50} {2,15}" -f "TYPE", "NAME", "SIZE") -ForegroundColor Cyan
    Write-Host ("="*80) -ForegroundColor DarkGray

    [long]$totalSize = 0
    [int]$dirCount = 0
    [int]$fileCount = 0

    foreach ($entry in $sorted) {
        $totalSize += $entry.Size
        $formattedSize = Format-LssSize -Bytes $entry.Size
        $displayName = $entry.Item.Name
        if ($displayName.Length -gt 48) {
            $displayName = $displayName.Substring(0, 45) + "..."
        }

        if ($entry.IsFolder) {
            $dirCount++
            Write-Host ("{0,-8} {1,-50} {2,15}" -f "📁 DIR", $displayName, $formattedSize) -ForegroundColor Yellow
        }
        else {
            $fileCount++
            Write-Host ("{0,-8} {1,-50} {2,15}" -f "📄 FILE", $displayName, $formattedSize) -ForegroundColor Green
        }
    }
    Write-Host ("="*80) -ForegroundColor DarkGray
    $formattedTotalSize = Format-LssSize -Bytes $totalSize
    Write-Host ("Total: $dirCount Directories, $fileCount Files | Total Size: $formattedTotalSize`n") -ForegroundColor Cyan
}