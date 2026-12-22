from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/")
def home():
    return jsonify(message="Hello from CI/CD", version="1.0.0")


@app.get("/health")
def health():
    return jsonify(status="ok"), 200
