#!/bin/bash
# monitor-procesos.sh
# Autor: Robert Roque
# Fecha: 2026-11-28
# Uso: ./monitor-procesos.sh
# Descripcion: informa procesos por consumo y por estado, y demuestra el
# ciclo completo de lanzar y terminar un proceso.

set -euo pipefail

echo "=== Monitor de procesos ==="
echo "Usuario: $USER"
echo "Fecha: $(date)"
echo ""

echo "=== Procesos del usuario ordenados por %CPU ==="
ps -u "$USER" -o pid,stat,%cpu,%mem,comm --sort=-%cpu | head -n 20
echo ""

echo "=== Procesos del usuario por estado (STAT) ==="
ps -u "$USER" -o pid,stat,comm --sort=stat
echo ""

echo "=== Ciclo de proceso en segundo plano ==="
sleep 30 &
PID_HIJO=$!
echo "Proceso iniciado con PID: $PID_HIJO"
ps -p "$PID_HIJO" -o pid,ppid,stat,comm

sleep 1
kill "$PID_HIJO" 2>/dev/null || true
wait "$PID_HIJO" 2>/dev/null || true
echo "Proceso $PID_HIJO finalizado y limpiado."
