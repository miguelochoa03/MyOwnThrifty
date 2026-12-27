import os
from pathlib import Path

import psycopg
from dotenv import load_dotenv

ROOT_DIR = Path(__file__).resolve().parents[2]
load_dotenv(ROOT_DIR / ".env")


def get_listings_from_database():
    url = os.environ["DATABASE_URL"].replace("postgresql+psycopg://", "postgresql://")
    with psycopg.connect(url) as conn:
        with conn.cursor() as cur:
            cur.execute(
                "SELECT id, title, price, size, condition, city, status FROM listing ORDER BY id"
            )
            rows = cur.fetchall()

    listings = []
    for row in rows:
        listings.append(
            {
                "id": row[0],
                "title": row[1],
                "price": float(row[2]),
                "size": row[3],
                "condition": row[4],
                "city": row[5],
                "status": row[6],
            }
        )
    return listings