import os

from flask import Flask, send_file


def create_app(test_config=None):
    app = Flask(__name__, instance_relative_config=True)

    # a simple page that says hello
    @app.route("/how_are_you")
    def how_are_you():
        path = "hi.txt"
        return send_file(path, as_attachment=False)

    return app
