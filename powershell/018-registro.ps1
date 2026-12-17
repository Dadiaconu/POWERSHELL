if ($IsLinux -or $IsMacOS) {
    $carpeta = Join-Path $HOME "PracticasPS"
}
else {
    $carpeta = "C:\PracticasPS"
}
$archivo = Join-Path $carpeta "registro.txt"

if (-not (Test-Path $carpeta)) {
    New-Item -Path $carpeta -ItemType Directory | Out-Null
    Write-Host "Carpeta creada: $carpeta"
}
else {
    Write-Host "La carpeta ya existe"
}

$usuario = [Environment]::UserName
$linea = "$(Get-Date -Format 'dd/MM/yyyy HH:mm:ss') - Usuario: $usuario"
Add-Content -Path $archivo -Value $linea
Write-Host "Línea añadida al registro"

Write-Host "--- Contenido de registro.txt ---"
Get-Content -Path $archivo
