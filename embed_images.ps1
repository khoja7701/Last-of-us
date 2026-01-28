# Read HTML content
$htmlPath = "c:\Users\user\OneDrive\Desktop\last of us\index.html"
$html = [System.IO.File]::ReadAllText($htmlPath)
$assetsDir = "c:\Users\user\OneDrive\Desktop\last of us\assets"

# Create mapping of images
$images = Get-ChildItem -Path $assetsDir -Filter "*.png"

foreach ($img in $images) {
    $imgName = $img.Name
    $imgPath = $img.FullName
    $oldSrc = "assets/" + $imgName
    
    Write-Host "Processing: $imgName"
    
    # Read image and convert to base64
    $bytes = [System.IO.File]::ReadAllBytes($imgPath)
    $base64 = [Convert]::ToBase64String($bytes)
    $dataUri = "data:image/png;base64," + $base64
    
    # Replace in HTML
    $html = $html.Replace($oldSrc, $dataUri)
    
    Write-Host "  Done: $imgName"
}

# Save the modified HTML
[System.IO.File]::WriteAllText($htmlPath, $html)
Write-Host ""
Write-Host "All images embedded successfully!"
Write-Host "New file size: $((Get-Item $htmlPath).Length / 1MB) MB"
