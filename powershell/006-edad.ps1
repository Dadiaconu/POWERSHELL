$edad = [int](Read-Host "¿Cuántos años tienes?")

if ($edad -lt 0) {
    Write-Host "Edad no válida"
}
elseif ($edad -lt 18) {
    Write-Host "Eres menor de edad"
}
elseif ($edad -lt 65) {
    Write-Host "Eres mayor de edad"
}
else {
    Write-Host "Estás en edad de jubilación"
}
