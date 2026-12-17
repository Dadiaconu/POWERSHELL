for ($i = 1; $i -le 10; $i++) {
    Write-Host $i
}

Write-Host "Pares:" -NoNewline
for ($i = 2; $i -le 20; $i += 2) {
    Write-Host " $i" -NoNewline
}
Write-Host ""   # salto de línea final
