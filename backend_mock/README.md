# Backend mock

Projet Python Flask minimaliste utilisable pour tester

## Développement local

1. Créer un environnement virtuel :
```sh
python -m venv .venv
```

2. Activer l'environnement :
```sh
source .venv/bin/activate
```

L'activation de l'environnement virtuel assigne une valeur à la variable `$VIRTUAL_ENV`.o

Pour vérifier le chemin vers le `venv` :
```sh
echo $VIRTUAL_ENV
```

3. Installer les dépendances :
```sh
pip install
```

4. Démarrer l'application :
```sh
flask --app '__init__:create_app' run --debug
```
