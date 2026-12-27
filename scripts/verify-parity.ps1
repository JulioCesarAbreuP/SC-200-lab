$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$skip = @(".git", "docs", "scripts", ".github")
$errors = New-Object System.Collections.Generic.List[string]

$dirs = Get-ChildItem -Path $repoRoot -Directory |
    Where-Object { $_.Name -notin $skip } |
    Sort-Object Name

foreach ($dir in $dirs) {
    $mds  = Get-ChildItem -Path $dir.FullName -Filter "*.md"  -File
    $kqls = Get-ChildItem -Path $dir.FullName -Filter "*.kql" -File

    $mdNames  = $mds  | ForEach-Object { [IO.Path]::GetFileNameWithoutExtension($_.Name) }
    $kqlNames = $kqls | ForEach-Object { [IO.Path]::GetFileNameWithoutExtension($_.Name) }

    # 1. Paridad .md <-> .kql
    foreach ($name in $mdNames) {
        if ($name -notin $kqlNames) {
            $errors.Add("[$($dir.Name)] Falta archivo .kql para '$name.md'")
        }
    }
    foreach ($name in $kqlNames) {
        if ($name -notin $mdNames) {
            $errors.Add("[$($dir.Name)] Falta archivo .md para '$name.kql'")
        }
    }

    # 2. Archivos vacios
    foreach ($file in (@($mds) + @($kqls))) {
        $text = [IO.File]::ReadAllText($file.FullName, [Text.Encoding]::UTF8)
        if ([string]::IsNullOrWhiteSpace($text)) {
            $errors.Add("[$($dir.Name)] Archivo vacio: '$($file.Name)'")
        }
    }

    # 3. Enlaces rotos a assets/ y archivos huerfanos en assets/
    $assetsDir = Join-Path $dir.FullName "assets"
    $diskAssets = if (Test-Path $assetsDir) {
        Get-ChildItem -Path $assetsDir -File | Select-Object -ExpandProperty Name
    } else {
        @()
    }

    $referencedAssets = New-Object System.Collections.Generic.HashSet[string]([StringComparer]::OrdinalIgnoreCase)

    foreach ($md in $mds) {
        $text = [IO.File]::ReadAllText($md.FullName, [Text.Encoding]::UTF8)
        $matches = [regex]::Matches($text, 'assets/([A-Za-z0-9._-]+)')
        foreach ($m in $matches) {
            $img = $m.Groups[1].Value
            [void]$referencedAssets.Add($img)
            if ($img -notin $diskAssets) {
                $errors.Add("[$($dir.Name)] Enlace roto en '$($md.Name)': 'assets/$img' no existe")
            }
        }
    }

    foreach ($img in $diskAssets) {
        if (-not $referencedAssets.Contains($img)) {
            $errors.Add("[$($dir.Name)] Asset huerfano (no referenciado): 'assets/$img'")
        }
    }
}

if ($errors.Count -gt 0) {
    Write-Host "ERRORES DE PARIDAD DETECTADOS ($($errors.Count)):" -ForegroundColor Red
    $errors | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }
    exit 1
}

Write-Host "OK: Paridad .md/.kql, contenido no vacio y referencias a assets/ verificadas." -ForegroundColor Green
exit 0
