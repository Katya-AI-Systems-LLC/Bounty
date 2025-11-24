from flask import Flask, request, jsonify, render_template_string
import os, psycopg2, hashlib
try:
    from flask_limiter import Limiter
    from flask_limiter.util import get_remote_address
except Exception:
    Limiter = None

app = Flask(__name__)
DB_URL = os.environ.get('DATABASE_URL', 'postgresql://ctf:ctfpass@db:5432/ctfdb')

def get_conn():
    return psycopg2.connect(DB_URL)

# Apply simple rate limiter if available
limiter = None
if Limiter:
    limiter = Limiter(app, key_func=get_remote_address, default_limits=["30 per minute"])

@app.route('/')
def index():
    # simple UI for scoreboard and submission form
    return render_template_string("""<!doctype html>
    <html>
    <head><title>REChain Scoring</title></head>
    <body>
    <h2>REChain Scoring Service</h2>
    <form id="submit" method="post" action="/api/submit">
      User: <input name="user" /><br/>
      Flag: <input name="flag" /><br/>
      <button type="submit">Submit</button>
    </form>
    <h3>Scoreboard</h3>
    <div id="board"></div>
    <script>
    async function loadBoard(){ let r=await fetch('/api/scoreboard'); let j=await r.json(); document.getElementById('board').innerText = JSON.stringify(j, null, 2); }
    loadBoard();
    </script>
    </body></html>""")

@app.route('/api/submit', methods=['POST'])
def submit():
    data = request.json if request.is_json else request.form.to_dict()
    user = data.get('user', 'anonymous')
    flag = data.get('flag', '')
    if not flag:
        return jsonify({'result':'error','error':'no flag provided'}), 400
    try:
        flag_hash = hashlib.sha256(flag.encode()).hexdigest()
        conn = get_conn()
        cur = conn.cursor()
        # check if hash exists
        cur.execute("SELECT challenge_id FROM flags WHERE flag_hash = %s", (flag_hash,))
        row = cur.fetchone()
        accepted = False
        challenge_id = None
        if row:
            accepted = True
            challenge_id = row[0]
        # record submission
        cur.execute("INSERT INTO submissions (user_name, challenge_id, flag, accepted) VALUES (%s,%s,%s,%s)",
                    (user, challenge_id, flag, accepted))
        conn.commit()
        cur.close()
        conn.close()
        if accepted:
            return jsonify({'result':'accepted','challenge':challenge_id})
        else:
            return jsonify({'result':'rejected'}), 400
    except Exception as e:
        return jsonify({'result':'error','error':str(e)}), 500

@app.route('/api/scoreboard')
def scoreboard():
    try:
        conn = get_conn()
        cur = conn.cursor()
        cur.execute("SELECT user_name, COUNT(*) FILTER (WHERE accepted) AS points FROM submissions GROUP BY user_name ORDER BY points DESC")
        rows = cur.fetchall()
        cur.close()
        conn.close()
        return jsonify({'scoreboard':[{'user':r[0],'points':r[1]} for r in rows]})
    except Exception as e:
        return jsonify({'result':'error','error':str(e)}), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
