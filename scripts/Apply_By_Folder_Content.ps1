$RepoRoot  = Split-Path -Parent $PSScriptRoot
$EmptyIcon = Join-Path $RepoRoot "ICO_Windows_Icons\02_2D_Flat_Styles\05_Empty_Back_Flap.ico"
$FullIcon  = Join-Path $RepoRoot "ICO_Windows_Icons\02_2D_Flat_Styles\02_Open_With_Documents.ico"

$Targets = @('Desktop', 'Documents', 'Downloads', 'Pictures', 'Music', 'Videos')

foreach ($dir in $Targets) {
    $path = Join-Path $env:USERPROFILE $dir
    if (Test-Path -LiteralPath $path) {
        Get-ChildItem -LiteralPath $path -Directory -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
            $count = @(Get-ChildItem -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'desktop.ini' }).Count
            $ico = if ($count -eq 0) { $EmptyIcon } else { $FullIcon }
            $ini = Join-Path $_.FullName 'desktop.ini'

            if (Test-Path -LiteralPath $ini) { attrib -s -h -r "$ini" }
            @('[.ShellClassInfo]', "IconResource=$ico,0") | Set-Content -LiteralPath $ini -Encoding Unicode
            attrib +s +h "$ini"
            attrib +r "$($_.FullName)"
        }
    }
}

ie4uinit.exe -show
Write-Host "[SUCCESS] Empty and non-empty user folders updated!" -ForegroundColor Green
