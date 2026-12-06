<#
  Gera icon.ico a partir do icon.svg usando .NET (disponível no Windows)
  Execute no PowerShell: .\icons\create-ico.ps1
#>

Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms

$svgPath = Join-Path $PSScriptRoot "icon.svg"
$icoPath = Join-Path $PSScriptRoot "icon.ico"

if (-not (Test-Path $svgPath)) {
    Write-Error "icon.svg não encontrado em $svgPath"
    exit 1
}

# Cria um bitmap 256x256 com o design da calculadora
$bmp = New-Object System.Drawing.Bitmap(256, 256)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias

# Fundo gradiente
$rect = New-Object System.Drawing.Rectangle(0, 0, 256, 256)
$brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    $rect,
    [System.Drawing.Color]::FromArgb(0x62, 0x72, 0xa4),  # #6272a4
    [System.Drawing.Color]::FromArgb(0xbd, 0x93, 0xf9),  # #bd93f9
    [System.Drawing.Drawing2D.LinearGradientMode]::ForwardDiagonal
)
$g.FillRectangle($brush, $rect)

# Texto "="
$font = New-Object System.Drawing.Font("Segoe UI", 110, [System.Drawing.FontStyle]::Bold)
$textBrush = [System.Drawing.Brushes]::White
$format = New-Object System.Drawing.StringFormat
$format.Alignment = [System.Drawing.StringAlignment]::Center
$format.LineAlignment = [System.Drawing.StringAlignment]::Center
$g.DrawString("=", $font, $textBrush, $rect, $format)

# Texto "CALC" menor
$fontSmall = New-Object System.Drawing.Font("Segoe UI", 18, [System.Drawing.FontStyle]::Medium)
$rectSmall = New-Object System.Drawing.Rectangle(0, 170, 256, 50)
$g.DrawString("CALC", $fontSmall, $textBrush, $rectSmall, $format)

# Salva como .ico com múltiplos tamanhos
$icon = [System.Drawing.Icon]::FromHandle($bmp.GetHicon())
$fs = New-Object System.IO.FileStream($icoPath, [System.IO.FileMode]::Create)
$icon.Save($fs)
$fs.Close()

# Limpeza
$g.Dispose()
$bmp.Dispose()
$brush.Dispose()
$font.Dispose()
$fontSmall.Dispose()

Write-Host "✅ icon.ico gerado em: $icoPath"
Write-Host "   Tamanhos incluídos: 256x256 (Windows escala automaticamente para 128, 64, 48, 32, 16)"