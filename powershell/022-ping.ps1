$equipos = @("127.0.0.1", "192.168.1.1", "8.8.8.8", "192.168.1.250")
$respondidos = 0

Write-Host "Comprobando $($equipos.Count) equipos..."

foreach ($equipo in $equipos) {
    $etiqueta = $equipo.PadRight(15)
    if (Test-Connection -ComputerName $equipo -Count 1 -Quiet) {
        Write-Host $etiqueta -NoNewline
        Write-Host "responde" -ForegroundColor Green
        $respondidos++
    }
    else {
        Write-Host $etiqueta -NoNewline
        Write-Host "no responde" -ForegroundColor Red
    }
}

Write-Host "Han respondido $respondidos de $($equipos.Count) equipos"
