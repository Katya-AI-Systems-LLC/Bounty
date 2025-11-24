from flask import Flask, request, render_template_string
import os, psycopg2

app = Flask(__name__)

DB_URL = os.environ.get("DATABASE_URL", "postgresql://ctf:ctfpass@db:5432/ctfdb")

def get_conn():
    return psycopg2.connect(DB_URL)

# intentionally vulnerable search endpoint (SQL injection)
@app.route('/')
def index():
    return '<h2>Welcome to REChain Web SQL Challenge</h2><p>Use /search?name= to find users.</p>'

@app.route('/search')
def search():
    name = request.args.get('name', '')
    # Vulnerable: direct string interpolation into SQL
    query = f"SELECT id, username, email FROM users WHERE username = '{name}';"
    try:
        conn = get_conn()
        cur = conn.cursor()
        cur.execute(query)
        rows = cur.fetchall()
        cur.close()
        conn.close()
        if not rows:
            return render_template_string("<p>No results for {{name}}</p>", name=name)
        html = '<h3>Results</h3><ul>'
        for r in rows:
            html += f"<li>{r[1]} ({r[2]})</li>"
        html += '</ul>'
        return html
    except Exception as e:
        return f"<pre>DB error: {e}</pre>", 500

# small endpoint to show hint and non-sensitive info
@app.route('/hint')
def hint():
    return "<p>Hint: parameterized queries are NOT used in search. Try SQL injection.</p>"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=80)
