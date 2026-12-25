import os
import psycopg
from flask import Flask, jsonify
from prometheus_flask_exporter import PrometheusMetrics

app = Flask(__name__)
PrometheusMetrics(app)

@app.get("/health")
def health():
    return jsonify(status="ok")

@app.get("/ready")
def ready():
    try:
        with psycopg.connect(os.environ["DATABASE_URL"], connect_timeout=2) as conn:
            conn.execute("SELECT 1")
    except (KeyError, psycopg.Error):
        app.logger.exception("database check failed")
        return jsonify(status="unavailable"), 503
    return jsonify(status="ready")
