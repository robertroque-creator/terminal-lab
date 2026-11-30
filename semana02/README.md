# Semana 02 - Fundamentos y sistema de archivos
## Que hace
`explorar-sistema.sh` recorre seis directorios de la jerarquia FHS (`/etc`, `/var`, `/home`, `/bin`, `/tmp` y `/proc`) y para cada uno imprime su funcion y un listado real de su contenido.
## Archivos
- `explorar-sistema.sh` - script principal
- `salida-ejemplo.txt` - salida capturada del script
- `README.md` - este archivo
## Como se ejecuta
```bash
cd semana02
chmod +x explorar-sistema.sh
./explorar-sistema.sh
./explorar-sistema.sh > salida-ejemplo.txt
