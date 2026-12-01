# lib/validaciones.sh — Validaciones de entrada del gestor de tareas
# Este archivo no se ejecuta: se carga con source desde gestor-tareas.sh

# Rechaza una descripcion vacia o formada solo por espacios
validar_no_vacia() {
    local texto="${1:-}"
    local sin_espacios="${texto//[[:space:]]/}"
    if [[ -z "$texto" || -z "$sin_espacios" ]]; then
        echo "La descripcion no puede estar vacia" >&2
        return 1
    fi
    return 0
}

# Exige que el id sea un numero entero
validar_id() {
    local id="${1:-}"
    if [[ ! "$id" =~ ^[0-9]+$ ]]; then
        echo "El id debe ser un numero" >&2
        return 1
    fi
    return 0
}
