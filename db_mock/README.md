# Conteneur de base de données

Fichiers de configuration permettant de créer une image de base de donnés PostgreSQL.

## Environnement de développement local

1. Préparation du fichier `.env` : prendre exemple sur le fichier `.env.example`
2. Création de l'image :
```sh
docker build -t <nom-image> .
```

Par exemple, le `<nom-image>` peut-être quelque chose comme `db_mock-local:0.1`.

2. Démarrage de l'image (avec re-direction de port) :
```sh
docker run -p 5454:5432 --env-file=.env <nom-image>
```
