$archivo = "nombres.txt"   # se crea en la carpeta desde la que ejecutas el script

Set-Content -Path $archivo -Value @("Ana", "Bruno", "Alicia", "Carlos", "Andrés")

$lineas = Get-Content -Path $archivo
$numero = 1
foreach ($linea in $lineas) {
    Write-Host "${numero}: $linea"
    $numero++
}

$conA = $lineas | Where-Object { $_ -like "A*" }

Write-Host "El archivo tiene $($lineas.Count) líneas"
Write-Host "Nombres que empiezan por A: $(@($conA).Count)"
