$ExtName = "crunchbase-monthly-limit-unlocker"
$ProjectRoot = Get-Item .
$OutDir = Join-Path $ProjectRoot.FullName "dist"

$FirefoxManifest = "manifest.firefox.json"
$ChromeManifest = "manifest.chrome.json"

if (-not (Test-Path $OutDir)) { 
    New-Item -ItemType Directory -Path $OutDir | Out-Null 
}

function Build-Extension($Type, $ManifestFile, $OutputFile) {
    Write-Host "`nBuilding $Type..." -ForegroundColor Cyan
    
    # Create a unique temp folder
    $TempPath = Join-Path ([System.IO.Path]::GetTempPath()) ([System.IO.Path]::GetRandomFileName())
    New-Item -ItemType Directory -Path $TempPath | Out-Null

    # Filtered copy logic
    $ExcludeList = @("dist", "store_assets", ".git", ".gitignore", "build.ps1", "CrunchbaseUnlimited.png", "manifest.firefox.json", "manifest.chrome.json", "LICENSE.md", "README.md")
    
    Get-ChildItem -Path $ProjectRoot.FullName | Where-Object { $ExcludeList -notcontains $_.Name } | ForEach-Object {
        Copy-Item -Path $_.FullName -Destination $TempPath -Recurse -Force
    }

    # Copy the specific manifest as manifest.json
    Copy-Item -Path (Join-Path $ProjectRoot.FullName $ManifestFile) -Destination (Join-Path $TempPath "manifest.json")

    # Strip Zone.Identifier (Alternate Data Streams) to prevent browser loading issues
    Get-ChildItem -Path $TempPath -Recurse | Unblock-File

    # Path for the final output
    $FinalPath = Join-Path $OutDir $OutputFile
    if (Test-Path $FinalPath) { Remove-Item $FinalPath -Force }

    # Zipping into a fresh .zip file
    Write-Host "Zipping into $OutputFile..."
    
    $TempZip = Join-Path $OutDir "$([System.IO.Path]::GetRandomFileName()).zip"
    
    # Use tar but force NO root prefix and ensure forward slashes
    # We change directory into the temp path and use globbing/listing
    # Run tar from within the folder to keep paths relative
    # We use '*' which PowerShell will expand to the list of file/folders
    # This keeps the paths in the zip clean (no './' prefix)
    Push-Location $TempPath
    try {
        tar -a -c -f $TempZip *
    } finally {
        Pop-Location
    }
    
    Move-Item -Path $TempZip -Destination $FinalPath -Force

    Write-Host "Success: Created $OutputFile" -ForegroundColor Green

    # Clean up
    Remove-Item -Path $TempPath -Recurse -Force
}

# Run Builds
Build-Extension "Chrome" $ChromeManifest "crunchbase-monthly-limit-unlocker-chrome.zip"
Build-Extension "Firefox" $FirefoxManifest "crunchbase-monthly-limit-unlocker-firefox.zip"

Write-Host "`nAll builds complete!" -ForegroundColor Green
