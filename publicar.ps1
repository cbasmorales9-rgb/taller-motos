# ============================================================
#  publicar.ps1  -  Copia el sitio, hace commit y lo sube a GitHub
#  Uso:  powershell -ExecutionPolicy Bypass -File publicar.ps1
# ============================================================
$ErrorActionPreference = "Stop"

$origen = "C:\Users\usuario\Documents\code\taller-de-mecanica-de-motos.html"
$carpetaImgOrigen = "C:\Users\usuario\Documents\code\img"
$carpetaRaiz = "C:\Users\usuario\Documents\code"
$destino = $PSScriptRoot

Write-Host "== 1/4 Copiando archivos ==" -ForegroundColor Cyan
Copy-Item $origen (Join-Path $destino "index.html") -Force

# Iconos del sitio: favicon.ico (barra/pestaña), icon.png y apple-touch-icon.png
foreach ($n in @("favicon.ico", "icon.png", "apple-touch-icon.png")) {
    $srcIcon = Join-Path $carpetaRaiz $n
    if (Test-Path $srcIcon) { Copy-Item $srcIcon (Join-Path $destino $n) -Force }
}
if (Test-Path $carpetaImgOrigen) {
    # Importante: copiar el CONTENIDO de la carpeta, no la carpeta en sí.
    # Si no, PowerShell anida el destino y queda img/img/...
    $destImg = Join-Path $destino "img"
    if (-not (Test-Path $destImg)) {
        New-Item -ItemType Directory -Path $destImg | Out-Null
    }
    Copy-Item (Join-Path $carpetaImgOrigen "*") $destImg -Recurse -Force

    # Limpia copias anidadas generadas por versiones anteriores
    $anidada = Join-Path $destImg "img"
    if (Test-Path $anidada) {
        Remove-Item $anidada -Recurse -Force
        Write-Host "   img/img eliminada (copia anidada)" -ForegroundColor Yellow
    }
}
Write-Host "   index.html actualizado" -ForegroundColor Green

Set-Location $destino

Write-Host "== 2/4 Commit ==" -ForegroundColor Cyan
git add -A
$pendiente = git status --short
if (-not $pendiente) {
    Write-Host "   No hay cambios para publicar." -ForegroundColor Yellow
    exit 0
}
$msg = "Actualizacion " + (Get-Date -Format "yyyy-MM-dd HH:mm")
git commit -m $msg | Out-Null
Write-Host "   $msg" -ForegroundColor Green

Write-Host "== 3/4 Push a GitHub ==" -ForegroundColor Cyan
git push origin main

Write-Host "== 4/4 Listo ==" -ForegroundColor Cyan
Write-Host "   Web: https://cbasmorales9-rgb.github.io/taller-motos/" -ForegroundColor Yellow
Write-Host "   GitHub Pages tarda ~30 segundos en actualizar." -ForegroundColor DarkGray
