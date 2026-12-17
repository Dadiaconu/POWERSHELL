$nota = [double](Read-Host "Introduce la nota (0-10)")

if ($nota -lt 0 -or $nota -gt 10) {
    Write-Host "Nota no válida" -ForegroundColor Red
}
elseif ($nota -lt 5) {
    Write-Host "Calificación: Suspenso"
}
elseif ($nota -lt 7) {
    Write-Host "Calificación: Aprobado"
}
elseif ($nota -lt 9) {
    Write-Host "Calificación: Notable"
}
else {
    Write-Host "Calificación: Sobresaliente"
}
