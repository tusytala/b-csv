# b-csv

Visor y editor de archivos CSV en VR-BASIC para el MSXVR.

Versión 1.0 (28 de diciembre de 2026), probada en un MSXVR real con la versión del sistema en desarrollo.

## Qué hace

- Abre un archivo CSV y muestra sus filas numeradas, paginadas de 20 en 20.
- Añade, edita y borra filas.
- Crea carpetas nuevas y guarda el archivo, también fuera de la carpeta del programa con rutas como `../nuevo.csv`.
- Si el archivo no existe, empieza vacío y al guardar lo crea.

## Teclas

- `L` lista las filas (ESPACIO sigue, `Q` vuelve).
- `A` añade una fila, con los campos separados por punto y coma.
- `E` edita una fila por su número.
- `B` borra una fila por su número.
- `N` crea una carpeta nueva.
- `G` guarda.
- `Q` sale.

## Uso

Ejecuta `B-CSV.BAS` en VR-BASIC y escribe la ruta del archivo, por ejemplo `datos/ejemplo.csv`.

## Notas

- La ñ se pinta con `CHR$(164)`, como en el navegador B-NAVIGATOR.
- La carga se protege con `ON ERROR`, porque `EOF` no avisa al final del archivo en esta versión.
- `CALL SPEED(100)` acelera el programa; pintar texto sigue siendo el límite.
