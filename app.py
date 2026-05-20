from flask import Flask, request

app = Flask(__name__)

@app.route('/')
def index():
    x = request.headers.get('X-Forwarded-For', 'Not present')
    return f"X-Forwarded-For: {x}\n"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
