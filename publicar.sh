#!/bin/bash
# =====================================================================
#  PUBLICAR LA WEB
#  Uso (en la Terminal, dentro de la carpeta de la web):
#     ./publicar.sh "Descripción breve de lo que has cambiado"
#
#  Hace todo de una vez:
#    1. Construye la web y comprueba que no hay errores
#    2. Guarda una versión de tus cambios (commit)
#    3. La sube a GitHub (push)
#    4. Actualiza la web pública (fernandoalda.github.io)
#  Si algo falla en el paso 1, se para y no publica nada.
# =====================================================================

set -e                      # parar en cuanto algo falle
cd "$(dirname "$0")"        # ir a la carpeta de la web, la llames desde donde la llames

mensaje="${1:-Actualización de la web}"

echo ""
echo "1/4  Construyendo la web..."
quarto render

echo ""
echo "2/4  Guardando versión..."
git add -A
if git diff --cached --quiet; then
  echo "     (no había cambios nuevos que guardar)"
else
  git commit -m "$mensaje"
fi

echo ""
echo "3/4  Subiendo a GitHub..."
git push

echo ""
echo "4/4  Publicando la web..."
quarto publish gh-pages --no-render --no-prompt --no-browser

echo ""
echo "✅  Listo. En 1-2 minutos estará en https://fernandoalda.github.io"
