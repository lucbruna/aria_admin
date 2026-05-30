# Create 192x192 icon
$size = 192
$bmp = New-Object System.Drawing.Bitmap $size,$size
$color = [System.Drawing.Color]::FromArgb(15,23,42) # #0f172a
for ($x = 0; $x -lt $size; $x++) {
    for ($y = 0; $y -lt $size; $y++) {
        $bmp.SetPixel($x, $y, $color)
    }
}
$bmp.Save("icon-192.png")
$bmp.Dispose()

# Create 512x512 icon
$size = 512
$bmp = New-Object System.Drawing.Bitmap $size,$size
$color = [System.Drawing.Color]::FromArgb(15,23,42) # #0f172a
for ($x = 0; $x -lt $size; $x++) {
    for ($y = 0; $y -lt $size; $y++) {
        $bmp.SetPixel($x, $y, $color)
    }
}
$bmp.Save("icon-512.png")
$bmp.Dispose()