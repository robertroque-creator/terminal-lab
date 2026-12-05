<#
.SYNOPSIS
Monitor de procesos y exportacion de informacion.

Autor: Robert Roque
Fecha: 2026-12-05
#>

[CmdletBinding()]
param (
    [int]$Top = 10,
    [string]$Salida = "procesos.csv"
)

Set-StrictMode -Version Latest

if ($Top -lt 1) {
    throw "Top debe ser mayor que cero."
}

# Obtener procesos y calcular memoria en MB
$procs = @(Get-Process | Select-Object Id, ProcessName, CPU, @{
    Name = 'MemMB'
    Expression = {
        [math]::Round($_.WorkingSet64 / 1MB, 1)
    }
})

Write-Output "=== PROCESOS CON MAS MEMORIA ==="

$procs |
    Sort-Object MemMB -Descending |
    Select-Object -First $Top |
    Format-Table -AutoSize |
    Out-String |
    Write-Output

Write-Output "=== PROCESO CON MAYOR MEMORIA ==="

$procs |
    Sort-Object MemMB -Descending |
    Select-Object -First 1 |
    Format-Table -AutoSize |
    Out-String |
    Write-Output

Write-Output "=== PROGRAMAS CON MAS INSTANCIAS ==="

$procs |
    Group-Object ProcessName |
    Sort-Object Count -Descending |
    Select-Object -First $Top Count, Name |
    Format-Table -AutoSize |
    Out-String |
    Write-Output

Write-Output "=== TRABAJO EN SEGUNDO PLANO ==="

$job = Start-Job -ScriptBlock {
    (Get-Process).Count
}

Wait-Job $job | Out-Null

$conteo = Receive-Job $job

Remove-Job $job

Write-Output "Procesos contados: $conteo"

Write-Output "=== EXPORTACION CSV ==="

$ruta = Join-Path $PSScriptRoot $Salida

$procs |
    Sort-Object MemMB -Descending |
    Select-Object Id, ProcessName, CPU, MemMB |
    Export-Csv -Path $ruta -NoTypeInformation

Write-Output "CSV generado: $ruta"
Write-Output "Total de registros: $($procs.Count)"
