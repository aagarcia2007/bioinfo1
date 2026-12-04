#!/usr/bin/env bash

# Uso: scripts/alinear_par.sh ID1 ID2

if [ "$#" -ne 2 ]; then
    echo "Uso: $0 ID1 ID2"
    exit 1
fi

archivo="datos/01_lgr_paralogos_4seq.faa"
salida="resultados/${1}_vs_${2}.needle"

if [ ! -f "$archivo" ]; then
    echo "No se encontró $archivo"
    exit 1
fi

if ! command -v needle >/dev/null 2>&1; then
    echo "Carga EMBOSS con module load emboss"
    exit 1
fi

mkdir -p resultados || exit 1

needle -asequence "${archivo}:$1" \
       -bsequence "${archivo}:$2" \
       -gapopen 10.0 \
       -gapextend 0.5 \
       -outfile "$salida" \
       -auto || exit 1

grep -E '^# (Length|Identity|Similarity|Gaps|Score):' "$salida"
