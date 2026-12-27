import path from "node:path";
import dotenv from "dotenv";
import pg from "pg";

dotenv.config({ path: path.resolve(__dirname, "../../../../.env") });

export type Listing = {
  id: number;
  title: string;
  price: number;
  size: string;
  condition: string;
  city: string;
  status: string;
};

export async function getListingsFromDatabase(): Promise<Listing[]> {
  const url = process.env.DATABASE_URL?.replace("postgresql+psycopg://", "postgresql://");
  const client = new pg.Client({ connectionString: url });
  await client.connect();

  const result = await client.query(
    "SELECT id, title, price, size, condition, city, status FROM listing ORDER BY id"
  );
  await client.end();

  return result.rows.map((row) => ({
    id: row.id,
    title: row.title,
    price: Number(row.price),
    size: row.size,
    condition: row.condition,
    city: row.city,
    status: row.status,
  }));
}
