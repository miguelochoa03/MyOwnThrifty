import os
from pathlib import Path

from dotenv import load_dotenv
from flask import Flask, jsonify
from flask_sqlalchemy import SQLAlchemy

ROOT_DIR = Path(__file__).resolve().parent.parent
load_dotenv(ROOT_DIR / ".env")

app = Flask(__name__)
app.config["SQLALCHEMY_DATABASE_URI"] = os.getenv("DATABASE_URL")
app.config["SQLALCHEMY_TRACK_MODIFICATIONS"] = False

db = SQLAlchemy(app)


class Listing(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    title = db.Column(db.String(200))
    price = db.Column(db.Float)
    size = db.Column(db.String(50))
    condition = db.Column(db.String(50))
    city = db.Column(db.String(100))
    status = db.Column(db.String(20))

    def to_dict(self):
        return {
            "id": self.id,
            "title": self.title,
            "price": self.price,
            "size": self.size,
            "condition": self.condition,
            "city": self.city,
            "status": self.status,
        }


def seed_listings():
    if Listing.query.count() > 0:
        return
    db.session.add(
        Listing(
            title="Blue denim jacket",
            price=18,
            size="M",
            condition="good",
            city="San Diego",
            status="available",
        )
    )
    db.session.add(
        Listing(
            title="Black sneakers",
            price=25,
            size="9",
            condition="fair",
            city="San Diego",
            status="sold",
        )
    )
    db.session.commit()


with app.app_context():
    db.create_all()
    seed_listings()


@app.get("/listings")
def get_listings():
    rows = Listing.query.all()
    return jsonify([row.to_dict() for row in rows])


if __name__ == "__main__":
    app.run(debug=True)
