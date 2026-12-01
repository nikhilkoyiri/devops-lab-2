from flask import Flask, jsonify
import os
import socket
import datetime

app = Flask(__name__)
DATA_FILE = "/data/visits.log"

@app.route("/")
def home():
    os.makedirs("/data", exist_ok=True)
    timestamp = datetime.datetime.utcnow().isoformat()
    with open(DATA_FILE, "a") as f:
        f.write(f"Visit at {timestamp} handled by {socket.gethostname()}\n")
    with open(DATA_FILE, "r") as f:
        count = len(f.readlines())
    return jsonify({
        "status": "running",
        "container_hostname": socket.gethostname(),
        "total_persistent_visits": count
    })

@app.route("/health")
def health():
    return jsonify({"status": "healthy"}), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
