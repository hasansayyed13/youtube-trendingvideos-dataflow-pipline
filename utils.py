from sqlalchemy import text
from pathlib import Path
from connectors.postgres import engine

BASE_DIR=Path(__file__).resolve().parent

def run_sql(file_name,params=None):
    query= (BASE_DIR / "sql" /file_name).read_text(
        encoding="utf-8")

    with engine.begin() as conn:
        conn.execute(text(query),params or {})