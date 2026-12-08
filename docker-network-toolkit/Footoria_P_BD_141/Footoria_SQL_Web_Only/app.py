from flask import Flask, render_template, request, jsonify
from sqlalchemy import create_engine, text
import os
import re

app = Flask(__name__)

DATABASE_URL = os.getenv("DATABASE_URL")
if not DATABASE_URL:
    raise RuntimeError("La variable DATABASE_URL est absente.")

engine = create_engine(DATABASE_URL, pool_pre_ping=True)


@app.route("/")
def index():
    return render_template("index.html")


@app.route("/api/sql", methods=["POST"])
def execute_sql():
    data = request.get_json(silent=True) or {}
    query = (data.get("query") or "").strip()

    if not query:
        return jsonify(success=False, error="Aucune requête fournie."), 400

    # Autoriser uniquement une requête SELECT ou WITH.
    # Les commentaires en tête sont retirés avant le contrôle.
    cleaned = re.sub(r"(?s)^(\s|--[^\n]*\n|/\*.*?\*/)*", "", query)
    if not re.match(r"(?is)^(SELECT|WITH)\b", cleaned):
        return jsonify(success=False, error="Seules les requêtes SELECT et WITH sont autorisées."), 403

    # Refuser les requêtes multiples.
    without_trailing_semicolon = cleaned.rstrip().removesuffix(";")
    if ";" in without_trailing_semicolon:
        return jsonify(success=False, error="Une seule requête SQL à la fois."), 400

    try:
        with engine.connect() as connection:
            # Mode lecture seule sur la session avant le démarrage automatique de la transaction.
            connection.execute(text("SET SESSION TRANSACTION READ ONLY"))
            result = connection.execute(text(without_trailing_semicolon))
            columns = list(result.keys())
            rows = [list(row) for row in result.fetchmany(500)]

        return jsonify(success=True, columns=columns, rows=rows, count=len(rows))
    except Exception as error:
        return jsonify(success=False, error=str(error)), 400


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.getenv("PORT", 8080)))
