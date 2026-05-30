Add-Type -AssemblyName System.Drawing
try {
    $bmp = New-Object System.Drawing.Bitmap 10,10
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.Clear([System.Drawing.Color]::Red)
    $bmp.Save("test.png")
    $g.Dispose()
    $bmp.Dispose()
    Write-Host "Success"
} catch {
    Write-Host $_
}