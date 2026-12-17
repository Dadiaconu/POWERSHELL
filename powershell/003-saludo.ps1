$nombre = Read-Host "¿Cómo te llamas?"
$ciudad = Read-Host "¿De qué ciudad eres?"

Write-Host "Hola, $nombre de $ciudad. ¡Bienvenido!"
Write-Host "Tu nombre tiene $($nombre.Length) letras."
Write-Host "En mayúsculas: $($nombre.ToUpper())"
