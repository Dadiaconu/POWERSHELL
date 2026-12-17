do {
    $entrada = Read-Host "Dividendo (o 'salir')"

    if ($entrada -eq "salir") {
        Write-Host "Adiós"
    }
    else {
        try {
            $a = [double]$entrada                    
            $b = [double](Read-Host "Divisor")       
            if ($b -eq 0) {
                throw "DIVISION_CERO"
            }
            Write-Host "$a / $b = $($a / $b)"
        }
        catch {
            if ($_.Exception.Message -eq "DIVISION_CERO") {
                Write-Host "Error: no se puede dividir entre cero." -ForegroundColor Red
            }
            else {
                Write-Host "Error: lo que has escrito no es un número." -ForegroundColor Red
            }
        }
        finally {
            Write-Host "Fin del cálculo"
        }
    }
} until ($entrada -eq "salir")
