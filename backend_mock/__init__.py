import os

import psycopg2
from flask import Flask, send_file

from dotenv import load_dotenv, dotenv_values


def create_app(test_config=None):
    # Chargement des variables d'environnement
    load_dotenv()

    db_user = os.getenv("DB_USER")
    db_password = os.getenv("DB_PASSWORD")
    db_name = os.getenv("DB_NAME")
    db_port = os.getenv("DB_PORT")
    db_host = os.getenv("DB_HOST")

    app = Flask(__name__, instance_relative_config=True)

    # a simple page that says hello
    @app.route("/how_are_you")
    def how_are_you():
        path = "hi.txt"
        return send_file(path, as_attachment=False)

    @app.route("/quotes")
    def get_quotes():
        conn = psycopg2.connect(
            database=db_name,
            user=db_user,
            password=db_password,
            host=db_host,
            port=db_port,
        )

        cursor = conn.cursor()
        cursor.execute("SELECT * FROM quote;")
        rows = cursor.fetchall()
        return rows

    return app
