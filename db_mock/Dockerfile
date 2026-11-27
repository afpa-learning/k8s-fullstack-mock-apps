FROM docker.io/postgres:19.0-alpine

# TODO utiliser des "build secrets" pour charger des variables cachées
# Par exemple avec : https://hub.docker.com/_/postgres#docker-secrets
ENV POSTGRES_DB=db-mock
ENV POSTGRES_PASSWORD=supersecuredadminpassword!

COPY ./dump /docker-entrypoint-initdb.d/

EXPOSE 5432
