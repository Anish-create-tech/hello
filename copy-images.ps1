# Copy common images from your Downloads folder into the repo's images/ folder so GitHub Pages can serve them.
# Usage: run this in PowerShell on your machine (Windows).

$repo = Join-Path $env:USERPROFILE 'OneDrive\patanhi\hg'
$imagesDir = Join-Path $repo 'images'
if (-not (Test-Path $imagesDir)) { New-Item -ItemType Directory -Path $imagesDir | Out-Null }

$downloads = Join-Path $env:USERPROFILE 'Downloads'

# List of filenames to copy from Downloads -> hg/images (update if your filenames differ)
$files = @(
    'RxRLandingPage-1600x1600.jpg',
    'istockphoto-509112518-612x612 (1).jpg',
    'shutterstock_2001891602-1024x580 (1).jpg'
)

nforeach ($f in $files) {
    $src = Join-Path $downloads $f
    $dst = Join-Path $imagesDir $f
    if (Test-Path $src) {
        Copy-Item -Path $src -Destination $dst -Force
        Write-Host "Copied: $f -> images/"
    } else {
        Write-Warning "Missing in Downloads: $f. Please place it in $downloads or update the script filenames."
    }
}

nWrite-Host "Done. Check the folder: $imagesDir"