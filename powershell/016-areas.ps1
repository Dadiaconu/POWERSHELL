function Get-AreaRectangulo {
    param(
        [double]$Base,
        [double]$Altura
    )
    return $Base * $Altura
}

function Get-AreaCirculo {
    param([double]$Radio)
    return [math]::Round([math]::PI * [math]::Pow($Radio, 2), 2)
}

$base   = [double](Read-Host "Base del rectángulo")
$altura = [double](Read-Host "Altura del rectángulo")
$areaRect = Get-AreaRectangulo -Base $base -Altura $altura
Write-Host "Área del rectángulo: $areaRect"

$radio = [double](Read-Host "Radio del círculo")
$areaCirc = Get-AreaCirculo -Radio $radio
Write-Host "Área del círculo: $areaCirc"
