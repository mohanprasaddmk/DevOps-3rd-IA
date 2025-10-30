from flask import Flask

app = Flask(__name__)

@app.route("/")
def hello_world():
    return "<p>Hello, World! This is a Flask application deployed via a full DevOps pipeline.</p>"
