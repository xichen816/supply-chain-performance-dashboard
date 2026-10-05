import os
import pandas as pd
from sqlalchemy import create_engine
from dotenv import load_dotenv

load_dotenv()

DB_USER = os.environ["DB_USER"]
DB_PASSWORD = os.environ["DB_PASSWORD"]
DB_HOST = os.environ["DB_HOST"]
DB_PORT = os.environ["DB_PORT"]
DB_NAME = os.environ["DB_NAME"]

CSV_PATH = "data/raw/DataCoSupplyChainDataset.csv"

print("Reading CSV...")
df = pd.read_csv(CSV_PATH, encoding="latin1")
print(f"Loaded {len(df)} rows, {len(df.columns)} columns")

# Normalize column ids
df.columns = (
    df.columns
    .str.strip()
    .str.lower()
    .str.replace(r"[^\w\s]", "", regex=True)
    .str.replace(r"\s+", "_", regex=True)
)

engine = create_engine(f"postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}")

print("Writing to raw_orders table...")
df.to_sql("raw_orders", engine, if_exists="replace", index=False)
print("Done.")