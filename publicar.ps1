# ============================================================
#  publicar.ps1  -  Copia el sitio, hace commit y lo sube a GitHub
#  Uso:  powershell -ExecutionPolicy Bypass -File publicar.ps1
# ============================================================
$ErrorActionPreference = "Stop"

$origen = "C:\Users\usuario\Documents\code\taller-de-mecanica-de-motos.html"
$carpetaImgOrigen = "C:\Users\usuario\Documents\code\img"
$destino = $PSScriptRoot

Write-Host "== 1/4 Copiando archivos ==" -ForegroundColor Cyan
Copy-Item $origen (Join-Path $destino "index.html") -Force
if (Test-Path $carpetaImgOrigen) {
    Copy-Item $carpetaImgOrigen (Join-Path $destino "img") -Recurse -Force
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
