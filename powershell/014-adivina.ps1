$secreto = Get-Random -Minimum 1 -Maximum 21   
$intentos = 0

Write-Host "He pensado un número del 1 al 20. ¡Adivínalo!"

do {
    $intento = [int](Read-Host "Tu intento")
    $intentos++

    if ($intento -lt $secreto) {
        Write-Host "Es mayor"
    }
    elseif ($intento -gt $secreto) {
        Write-Host "Es menor"
    }
} until ($intento -eq $secreto)

Write-Host "¡Correcto! Lo has adivinado en $intentos intentos."
