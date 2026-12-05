<#
.SYNOPSIS
Analisis de un registro de acceso web usando objetos.

.DESCRIPTION
Convierte cada linea de acceso.log en un objeto con propiedades
y responde preguntas agrupando y filtrando esos objetos.

Autor: Wendy Torrico
Fecha: 2026-12-03
Uso: pwsh ./analizar-datos.ps1 [-Log <ruta>]
#>

param (
    [string] $Log = "acceso.log"
)

Write-Output " === Analisis de $Log === "
Write-Output " "

if (-not (Test-Path -LiteralPath $Log -PathType Leaf)) {
    throw "No se encontro el archivo: $Log"
}

$registros = @(
    Get-Content -LiteralPath $Log | ForEach-Object {
        if ($_ -match '^(\S+).*\[(\d{2}/\w{3}/\d{4}):(\d{2}):.*\]\s+"\S+\s+(\S+)\s+HTTP/[\d.]+"\s+(\d{3})\s+(\d+)$') {
            [PSCustomObject]@{
                IP       = $Matches[1]
                Hora     = $Matches[3]
                Recurso  = $Matches[4]
                Estado   = [int]$Matches[5]
                Bytes    = [int]$Matches[6]
            }
        }
    }
)

if ($registros.Count -eq 0) {
    throw "No se encontraron registros validos."
}

Write-Output "Registros leidos: $($registros.Count)"
Write-Output " "

Write-Output " === Top 5 IP con mas peticiones === "

$registros |
    Group-Object IP |
    Sort-Object Count -Descending |
    Select-Object -First 5 Count, Name |
    Format-Table -AutoSize | Out-String | Write-Output

Write-Output " === Conteo por codigo de estado === "

$registros |
    Group-Object Estado |
    Sort-Object Name |
    Select-Object Name, Count |
    Format-Table -AutoSize | Out-String | Write-Output
