#!/bin/bash
set -e

# Archivo de dependencias
REQ_FILE="requirements.txt"

# Generar salida temporal de pip freeze
TMP_FILE=$(mktemp)
pip freeze | sort > "$TMP_FILE"

# Ordenar también el archivo de requirements
sort "$REQ_FILE" > "${REQ_FILE}.sorted"

# Comparar
if ! diff -u "${REQ_FILE}.sorted" "$TMP_FILE"; then
  echo "❌ requirements.txt no está sincronizado con pip freeze"
  echo "Ejecutá: pip freeze > requirements.txt"
  rm "$TMP_FILE" "${REQ_FILE}.sorted"
  exit 1
fi

echo "✅ requirements.txt está sincronizado"
rm "$TMP_FILE" "${REQ_FILE}.sorted"