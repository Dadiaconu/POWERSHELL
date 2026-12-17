$clave = Read-Host "Escribe una contraseña"
$valida = $true

if ($clave.Length -lt 8) {
    Write-Host "- Debe tener al menos 8 caracteres"
    $valida = $false
}
if ($clave -notmatch "\d") {
    Write-Host "- Le falta al menos un número"
    $valida = $false
}
if ($clave -cnotmatch "[A-Z]") {
    Write-Host "- Le falta al menos una letra mayúscula"
    $valida = $false
}

if ($valida) {
    Write-Host "Contraseña válida" -ForegroundColor Green
}
else {
    Write-Host "Contraseña NO válida" -ForegroundColor Red
}
