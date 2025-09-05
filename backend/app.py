from flask import Flask, request, jsonify
import mysql.connector


app = Flask(__name__)

# Database connection
db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="trading_app"
)
cursor = db.cursor(dictionary=True)

# Sample route - User Login
@app.route('/login', methods=['POST'])
def login():
    data = request.json
    username = data['username']
    password = data['password']

    cursor.execute("SELECT * FROM users WHERE username=%s AND password=%s", (username, password))
    user = cursor.fetchone()

    if user:
        return jsonify({"status": "success", "user": user})
    else:
        return jsonify({"status": "error", "message": "Invalid credentials"})

# Example: Get Quotes
@app.route('/quotes', methods=['GET'])
def get_quotes():
    cursor.execute("SELECT * FROM quotes")
    quotes = cursor.fetchall()
    return jsonify(quotes)

if __name__ == '__main__':
    app.run(debug=True)
