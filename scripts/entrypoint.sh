echo "Waiting for Postgres via psycopg..."
python - <<'PY'
import os, time, sys
import psycopg

raw = os.getenv("PG_DSN") or os.getenv("DATABASE_URL") or ""
dsn = raw.replace("postgresql+psycopg", "postgresql")

if not dsn.startswith("postgresql://"):
    print(f"Invalid DSN for psycopg: {dsn!r}")
    sys.exit(1)

for _ in range(120):
    try:
        with psycopg.connect(dsn, connect_timeout=2) as conn:
            with conn.cursor() as cur:
                cur.execute("SELECT 1")
                print("DB is ready.")
                sys.exit(0)
    except Exception as e:
        print(f"DB not ready yet: {e}")
        time.sleep(1)
sys.exit(1)
PY

exec uvicorn src.main:app --host "$HOST" --port "$PORT" --reload
