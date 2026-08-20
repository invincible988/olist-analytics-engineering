import os
import pandas as pd
from sqlalchemy import create_engine

# 1. Setup connection - UPDATE CREDENTIALS HERE
#engine = create_engine('postgresql://postgres:password@localhost:5432/olist_db')
engine = create_engine('postgresql://billsychua@localhost:5432/olist_db')


# 2. Target the data folder
data_folder = 'data'

for file in os.listdir(data_folder):
    if file.endswith('.csv'):
        table_name = file.replace('.csv', '')
        file_path = os.path.join(data_folder, file)
        
        print(f"Loading {table_name} into Postgres...")
        
        df = pd.read_csv(file_path)
        df.to_sql(table_name, engine, schema='raw', if_exists='replace', index=False)

print("All tables loaded successfully!")