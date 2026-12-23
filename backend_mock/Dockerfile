FROM python:3.15.2-slim-trixie

# Déclaration de 2 variables d'environnements pour optimisation image
# PYTHONDONTWRITEBYTECODE : pas de création de .pyc (dans __pycache__), inutile en conteneur éphémère
# PYTHONUNBUFFERED : pas de buffering de stdout/stderr afin de pouvoir avec des logs en temps réel avec docker logs ou kubectl logs
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Installation des dépendances nécessaires pour la compilation de psycopg2
RUN apt-get update \
 && apt-get install -y --no-install-recommends build-essential libpq-dev \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /srv

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . ./backend_mock

# Création d'un utilisateur aux droits restreints
RUN useradd -r -u 10001 appuser
USER 10001

EXPOSE 8000
# Lancement de l'application en écoute sur 8000
# backend-mock:app correspond à "<module-python>:<nom-variable-objet-flask>"
# désactivation du "control server" (qui permet de modifier à chaud la configuration de gunicorn comme le nombre de workers)
CMD ["gunicorn", "--no-control-socket", "-b", "0.0.0.0:8000", "-w", "2", "backend_mock:create_app()"]
