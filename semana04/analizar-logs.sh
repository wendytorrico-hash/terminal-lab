#!/bin/bash
# analizar-logs.sh - Procesa acceso.log y genera un reporte de 4 secciones
# Autor: Nombre Apellido
# Fecha: 2026-02-15
# Uso: ./analizar-logs.sh
# Descripcion: lee acceso.log (en esta misma carpeta) y resume IPs, estados,
#              errores 500 y hora pico usando tuberias.

LOG="acceso.log"

echo "=== Top 5 IP con mas peticiones ==="
# awk extrae la IP (campo 1), sort agrupa iguales, uniq -c cuenta, sort -nr ordena descendente y head -n 5 recorta el top 5
awk '{print $1}' "$LOG" | sort | uniq -c | sort -nr | head -n 5

echo
echo "=== Conteo por codigo de estado ==="
# awk toma el codigo de estado (campo 9), sort agrupa, uniq -c cuenta y sort -n ordena de menor a mayor
awk '{print $9}' "$LOG" | sort | uniq -c | sort -n

echo
echo "=== Lineas con error 500 ==="
# grep busca " 500 " con espacios para evitar falsos positivos; || imprime alternativa si no hay coincidencias
grep " 500 " "$LOG" || echo "(ninguna)"

echo
echo "=== Hora pico (hora con mas peticiones) ==="
# primer cut separa por '[' y toma fecha+hora; segundo cut separa por ':' y toma la hora; luego se cuenta y ordena
cut -d'[' -f2 "$LOG" | cut -d':' -f2 | sort | uniq -c | sort -nr | head -n 1

echo
echo "Analisis completado."
