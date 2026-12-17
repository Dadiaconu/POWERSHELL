$dia = [int](Read-Host "Número del día (1-7)")

switch ($dia) {
    1 { Write-Host "Lunes" }
    2 { Write-Host "Martes" }
    3 { Write-Host "Miércoles" }
    4 { Write-Host "Jueves" }
    5 { Write-Host "Viernes" }
    6 { Write-Host "Sábado" }
    7 { Write-Host "Domingo" }
    default { Write-Host "Número no válido" }
}

if ($dia -ge 6 -and $dia -le 7) {
    Write-Host "¡Es fin de semana!"
}
