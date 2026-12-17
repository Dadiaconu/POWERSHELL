$n = [int](Read-Host "¿Qué tabla quieres?")

for ($i = 1; $i -le 10; $i++) {
    Write-Host "$n x $i = $($n * $i)"
}
