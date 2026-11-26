#!/bin/sh
set -e

# valeur par défaut si la variable n'est pas définie
# avec '-' : affectation de la valeur SI BACKEND_URL est null ou non assignée
export BACKEND_URL="${BACKEND_URL:-http://localhost:8080/how_are_you}"

# envsubst permet d'injecter les variables dans un fichier
# plus d'information ici : https://www.baeldung.com/linux/envsubst-command
# on ne substitue QUE BACKEND_URL (évite de toucher à d'autres "$" dans le fichier)
envsubst '${BACKEND_URL}' < /etc/app/config.template.js > /usr/share/nginx/html/config.js

echo "config.js généré (BACKEND_URL=${BACKEND_URL})"
