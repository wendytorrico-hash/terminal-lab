# Semana 11 - El modelo de objetos

**Autor:** Wendy Torrico  
**Fecha:** 2026-12-03

## Que hace

El script `analizar-datos.ps1` convierte cada linea de `acceso.log`
en un objeto con las propiedades IP, Hora, Recurso, Estado y Bytes.

A partir de estos objetos realiza un analisis de los accesos
de un servidor web.

## Archivos

- `analizar-datos.ps1`: script principal.
- `acceso.log`: registro de entrada de 15 lineas.
- `reporte-ps.txt`: reporte generado.
- `README.md`: documentacion de la semana.

## Como se ejecuta

```bash
cd ~/terminal-lab/semana11
pwsh ./analizar-datos.ps1
pwsh ./analizar-datos.ps1 > reporte-ps.txt
pwsh ./analizar-datos.ps1 -Log otro-registro.log
```

## Que se aprendio

- Construccion de objetos propios con PSCustomObject.
- Captura de grupos mediante expresiones regulares y Matches.
- Conversion de tipos mediante int.
- Agrupacion mediante Group-Object.
- Filtrado mediante Where-Object.
- Calculos mediante Measure-Object.

## Que quedo pendiente

Como extension opcional se puede exportar la informacion
a CSV mediante Export-Csv y recuperarla con Import-Csv.
