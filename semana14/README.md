# CAPSTONE SEMANA 14
## Monitor de procesos

**Autor:** Robert Roque  
**Fecha:** 2026-12-05

### Descripcion

Script desarrollado en PowerShell para monitorear los procesos del sistema.

### Funcionalidades

- Obtener procesos en ejecucion.
- Calcular consumo de memoria en MB.
- Mostrar los procesos con mayor consumo.
- Agrupar procesos por nombre.
- Contar instancias de programas.
- Ejecutar trabajos en segundo plano.
- Exportar informacion a CSV.

### Archivos

- monitor-procesos.ps1
- procesos.csv
- README.md

### Ejecucion

```bash
pwsh ./monitor-procesos.ps1
```

### Parametros

```bash
pwsh ./monitor-procesos.ps1 -Top 5
pwsh ./monitor-procesos.ps1 -Salida prueba.csv
```

### Aprendizajes

- Propiedades calculadas.
- Group-Object.
- Start-Job.
- Wait-Job.
- Receive-Job.
- Remove-Job.
- Export-Csv.
- Import-Csv.

### Regla importante

Format-* se utiliza para presentar informacion en pantalla.
Export-* debe recibir objetos y no tablas previamente formateadas.
