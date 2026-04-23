$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path "public\sequence" | Out-Null
for ($i=1; $i -le 120; $i++) {
    $numStr = $i.ToString("D3")
    $source = "ezgif-frame-$numStr.jpg"
    $target = "public\sequence\dental_$numStr.jpg"
    if (Test-Path $source) {
        Copy-Item -Path $source -Destination $target -Force
    }
}
Write-Output "Done copying images"
