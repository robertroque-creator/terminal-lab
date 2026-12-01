# Semana 09 — Procesos y señales

**Autor:** Robert Roque  
**Fecha:** 2026-11-28  

## Script principal
- `monitor-procesos.sh`: muestra los procesos del usuario ordenados por `%CPU`, agrupados por estado (`STAT`) y ejecuta un proceso de prueba en segundo plano (`sleep 30 &`) para verificar su `PID` y cerrarlo limpiamente con `kill` y `wait`.

## Uso
./monitor-procesos.sh
