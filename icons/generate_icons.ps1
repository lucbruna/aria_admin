Add-Type -AssemblyName System.Drawing

function Generate-Icon {
    param (
        [int]$Size,
        [string]$OutputPath
    )
    $bitmap = New-Object System.Drawing.Bitmap $Size,$Size
    $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
    $backgroundColor = [System.Drawing.ColorTranslator]::FromHtml('#0f172a')
    $graphics.Clear($backgroundColor)
    $fontSize = $Size * 0.4
    $font = New-Object System.Drawing.Font("Arial",$fontSize,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel)
    $text = 'A'
    $textSize = $graphics.MeasureString($text,$font)
    $x = ($Size - $textSize.Width)/2
    $y = ($Size - $textSize.Height)/2
    $brush = [System.Drawing.Brushes]::White
    $graphics.DrawString($text,$font,$brush,$x,$y)
    $graphics.Dispose()
    $bitmap.Save($OutputPath,[System.Drawing.Imaging.ImageFormat]::Png)
    $bitmap.Dispose()
}

Generate-Icon -Size 192 -OutputPath 'icon-192.png'
Generate-Icon -Size 512 -OutputPath 'icon-512.png'