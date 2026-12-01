# Semana 09 - Procesos y senales

## Que hace

monitor-procesos.sh informa sobre los procesos del usuario actual:
los lista ordenados por consumo de CPU, identifica el que mas consume
y cuenta cuantos hay en cada estado.

Despues lanza un proceso sleep en segundo plano y lo termina en dos
etapas, primero con SIGTERM y, si no responde, con SIGKILL.

## Archivos

- monitor-procesos.sh - Script principal.
- reporte-ejemplo.txt - Salida capturada del script.
- README.md - Documentacion de la semana.

## Como se ejecuta

cd semana09
chmod +x monitor-procesos.sh
./monitor-procesos.sh

Para guardar el reporte:

./monitor-procesos.sh > reporte-ejemplo.txt

## Que se aprendio

- Seleccion de columnas y orden en ps con -o y --sort.
- Estados de un proceso: R, S, D, T y Z.
- Lanzamiento en segundo plano con & y captura del PID con $!.
- Diferencia entre SIGTERM y SIGKILL.
- Uso de kill -0 para comprobar si un proceso sigue vivo.

## Que quedo pendiente

Extension opcional: estudiar la captura de interrupciones mediante
trap para limpiar procesos si el script se interrumpe.

## Verificacion

Se ejecuto el monitor y se guardo su salida en reporte-ejemplo.txt.

Comprobaciones realizadas:
- Codigo de salida esperado: 0.
- Secciones del reporte: 6.
- Terminacion ordenada mediante SIGTERM.
- Archivos de la semana generados correctamente.
