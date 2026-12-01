# Semana 07 — Bash: condicionales

## Qué hace
`validador.sh` recibe una ruta, identifica si es un enlace simbólico, un directorio o un archivo regular, verifica permisos de lectura y contenido, y devuelve un código de salida distinto según el caso. `probar.sh` ejecuta los casos definidos en `casos-prueba.md` y compara los códigos obtenidos con los esperados.

## Archivos
- `validador.sh`: script principal de validación de rutas.
- `probar.sh`: ejecutor automatizado de los casos de prueba.
- `casos-prueba.md`: tabla de entradas y códigos de salida esperados.
- `datos/`: archivos y directorios de prueba (`archivo.txt`, `vacio.txt`, `sin-lectura.txt` y `mi-dir/`).
- `README.md`: documentación de la práctica de la semana 7.

## Cómo se ejecuta
cd ~/terminal-lab/semana07
chmod +x validador.sh probar.sh
./validador.sh ./datos/archivo.txt
./probar.sh

## Códigos de salida
| Código | Significado |
| :---: | :--- |
| `0` | Éxito (enlace simbólico, directorio o archivo regular legible, incluido vacío) |
| `1` | La ruta no existe |
| `2` | Uso incorrecto (cantidad de argumentos inválida) |
| `3` | Sin permiso de lectura |
| `4` | Tipo de archivo no contemplado (por ejemplo, `/dev/null`) |

## Qué se aprendió
- Diferencia entre `[ ... ]`, `[[ ... ]]` y `(( ... ))`, además de evitar comparar números con operadores de cadena.
- Orden de las pruebas sobre rutas y archivos: evaluar `-L` antes que `-e` para no ocultar enlaces rotos, y validar existencia/tipo antes de permisos (`-r`) o contenido (`-s`).
- Uso de códigos de salida específicos por tipo de fallo y lectura inmediata con `$?`.
- Definir primero los casos de prueba antes de escribir la lógica del script.
- Uso de `local` y `shift` dentro de funciones en `probar.sh`.

## Qué quedó pendiente
- Extensión opcional: aceptar varias rutas en una misma ejecución y devolver el peor código de salida encontrado.
-
