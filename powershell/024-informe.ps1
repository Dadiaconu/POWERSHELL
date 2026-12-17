param(
    [string]$Carpeta = $HOME,
    [int]$Cantidad = 10
)

if (-not (Test-Path $Carpeta)) {
    New-Item -Path $Carpeta -ItemType Directory | Out-Null
}

$fecha = Get-Date -Format "yyyy-MM-dd"
$archivoCsv = Join-Path $Carpeta "procesos_$fecha.csv"
$archivoTxt = Join-Path $Carpeta "resumen_$fecha.txt"

Get-Process |
    Sort-Object CPU -Descending |
    Select-Object -First $Cantidad Name, Id, CPU,
        @{Name = "MemoriaMB"; Expression = { [math]::Round($_.WorkingSet64 / 1MB, 1) }} |
    Export-Csv -Path $archivoCsv -NoTypeInformation -Encoding UTF8

$totalProcesos = (Get-Process | Measure-Object).Count
$resumen = @"
RESUMEN DEL SISTEMA
Equipo: $([Environment]::MachineName)
Usuario: $([Environment]::UserName)
Fecha: $(Get-Date -Format 'dd/MM/yyyy HH:mm:ss')
Versión de PowerShell: $($PSVersionTable.PSVersion)
Procesos en ejecución: $totalProcesos
"@
$resumen | Out-File -FilePath $archivoTxt -Encoding UTF8

Write-Host "Informe creado:"
Write-Host "  $archivoCsv"
Write-Host "  $archivoTxt"
