Add-Type -AssemblyName System.Drawing

# Create 192 icon
$size = 192
$bmp = New-Object System.Drawing.Bitmap $size,$size
$g = [System.Drawing.Graphics]::FromImage($bmp)
$bg = [System.Drawing.ColorTranslator]::FromHtml('#0f172a')
$g.Clear($bg)
$fontSize = $size * 0.4
$font = New-Object System.Drawing.Font("Arial",$fontSize,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel)
$text = 'A'
$textSize = $g.MeasureString($text,$font)
$x = ($size - $textSize.Width)/2
$y = ($size - $textSize.Height)/2
$brush = [System.Drawing.Brushes]::White
$g.DrawString($text,$font,$brush,$x,$y)
$g.Dispose()
$bmp.Save("icon-192.png")
$bmp.Dispose()

# Create 512 icon
$size = 512
$bmp = New-Object System.Drawing.Bitmap $size,$size
$g = [System.Drawing.Graphics]::FromImage($bmp)
$bg = [System.Drawing.ColorTranslator]::FromHtml('#0f172a')
$g.Clear($bg)
$fontSize = $size * 0.4
$font = New-Object System.Drawing.Font("Arial",$fontSize,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel)
$text = 'A'
$textSize = $g.MeasureString($text,$font)
$x = ($size - $textSize.Width)/2
$y = ($size - $textSize.Height)/2
$brush = [System.Drawing.Brushes]::White
$g.DrawString($text,$font,$brush,$x,$y)
$g.Dispose()
$bmp.Save("icon-512.png")
$bmp.Dispose()