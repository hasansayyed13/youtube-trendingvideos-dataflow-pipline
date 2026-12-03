from sqlalchemy import create_engine
from scripts.config import POSTGRES_DB_URL

engine = create_engine(POSTGRES_DB_URL,
                       pool_size=3,
                       max_overflow=8,
                       pool_timeout=30,
                       pool_recycle=1800,
                       pool_pre_ping=True)