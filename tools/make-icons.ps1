# Genera los iconos PNG de la PWA a partir del diseno de icon.svg
# Uso: powershell -ExecutionPolicy Bypass -File tools/make-icons.ps1
param([string]$OutDir = (Join-Path $PSScriptRoot ".."))

Add-Type -AssemblyName System.Drawing

function New-RoundedPath([double]$x, [double]$y, [double]$w, [double]$h, [double]$r) {
  $p = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = $r * 2
  if ($r -le 0) {
    $p.AddRectangle((New-Object System.Drawing.RectangleF([float]$x, [float]$y, [float]$w, [float]$h)))
    return $p
  }
  $p.AddArc([float]$x, [float]$y, [float]$d, [float]$d, 180, 90)
  $p.AddArc([float]($x + $w - $d), [float]$y, [float]$d, [float]$d, 270, 90)
  $p.AddArc([float]($x + $w - $d), [float]($y + $h - $d), [float]$d, [float]$d, 0, 90)
  $p.AddArc([float]$x, [float]($y + $h - $d), [float]$d, [float]$d, 90, 90)
  $p.CloseFigure()
  return $p
}

function Draw-Icon([int]$size, [string]$file, [bool]$maskable) {
  $ss = 4                       # supersampling para bordes suaves
  $s = $size * $ss
  $k = $s / 512.0
  $bmp = New-Object System.Drawing.Bitmap($s, $s)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.Clear([System.Drawing.ColorTranslator]::FromHtml("#0b0f1a"))

  # Panel de fondo
  $panelBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml("#121827"))
  if ($maskable) {
    # Sangrado completo: el sistema recorta la forma que quiera.
    $panel = New-RoundedPath 0 0 $s $s 0
    $g.FillPath($panelBrush, $panel)
  } else {
    $panel = New-RoundedPath (40 * $k) (40 * $k) (432 * $k) (432 * $k) (72 * $k)
    $g.FillPath($panelBrush, $panel)
    $pen = New-Object System.Drawing.Pen ([System.Drawing.ColorTranslator]::FromHtml("#1f2a3f")), ([float](3 * $k))
    $g.DrawPath($pen, $panel)
    $pen.Dispose()
  }

  # Bloques morados
  $blocks = @(@(204, 152), @(100, 256), @(204, 256), @(308, 256))
  $purple = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml("#a855f7"))
  foreach ($b in $blocks) {
    $p = New-RoundedPath ($b[0] * $k) ($b[1] * $k) (96 * $k) (96 * $k) (18 * $k)
    $g.FillPath($purple, $p)
    $p.Dispose()
  }

  # Brillo superior (25% blanco)
  $white = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(64, 255, 255, 255))
  foreach ($b in $blocks) {
    $p = New-RoundedPath (($b[0] + 10) * $k) (($b[1] + 10) * $k) (76 * $k) (20 * $k) (8 * $k)
    $g.FillPath($white, $p)
    $p.Dispose()
  }

  $g.Dispose()
  $final = New-Object System.Drawing.Bitmap($size, $size)
  $g2 = [System.Drawing.Graphics]::FromImage($final)
  $g2.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g2.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  $g2.DrawImage($bmp, 0, 0, $size, $size)
  $g2.Dispose()
  $target = Join-Path $OutDir $file
  $final.Save($target, [System.Drawing.Imaging.ImageFormat]::Png)
  $final.Dispose(); $bmp.Dispose(); $purple.Dispose(); $white.Dispose(); $panelBrush.Dispose()
  Write-Output "OK $file ($size x $size)"
}

Draw-Icon 192 "icon-192.png" $false
Draw-Icon 512 "icon-512.png" $false
Draw-Icon 512 "icon-maskable-512.png" $true
Draw-Icon 180 "apple-touch-icon.png" $false
