$productos = @("leche", "pan", "huevos", "arroz", "tomates")

Write-Host "Hay $($productos.Count) productos"
Write-Host "Primero: $($productos[0])"
Write-Host "Último: $($productos[-1])"

$numero = 1
foreach ($p in $productos) {
    Write-Host "${numero}. $p"
    $numero++
}

$nuevo = Read-Host "Añade un producto"
$productos += $nuevo
Write-Host "Ahora hay $($productos.Count) productos"
