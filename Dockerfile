FROM nginx:1.31.6-alpine

# Copie du dossier du site à héberger
COPY ./src /usr/share/nginx/html
COPY ./config-template.js /etc/app/config-template.js
COPY docker-entrypoint.d/50-create-config-js.sh /docker-entrypoint.d/50-create-config-js.sh

# modification des permission pour que le script d'entrée soit exécutable
RUN chmod +x /docker-entrypoint.d/50-create-config-js.sh

# Modification des permissions pour les fichiers du site
RUN chmod -R a=rX /usr/share/nginx/html

# Exposition du port (avec son protocol)
EXPOSE 80/tcp

# Lancement du serveur
CMD ["nginx", "-g", "daemon off;"]
