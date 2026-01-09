import pandas as pd
from sqlalchemy import create_engine
import os

USER = 'postgres'
PASS = '123456'
PORT = '5434'
DB_NAME = 'Recomendador'

engine = create_engine(f'postgresql://{USER}:{PASS}@127.0.0.1:{PORT}/{DB_NAME}')

files = {
    'raw_data/ratings.csv': 'ratings', # El pesado primero para probar
    'raw_data/links.csv': 'links',
    'raw_data/movies.csv': 'movies',
    'raw_data/tags.csv': 'tags'
}

try:
    for path, table in files.items():
        if os.path.exists(path):
            print(f"⏳ Procesando {path} (32M de filas)...")
            
            # Leemos por trozos para no saturar la memoria RAM de tu Mac
            chunks = pd.read_csv(path, chunksize=100000) 
            
            for i, chunk in enumerate(chunks):
                # La primera vez crea la tabla ('replace'), las siguientes añade ('append')
                mode = 'replace' if i == 0 else 'append'
                chunk.to_sql(table, engine, schema='raw', if_exists=mode, index=False, method='multi')
                if i % 10 == 0:
                    print(f"✅ Cargados { (i+1) * 100000 } registros...")
                    
    print("\n🚀 ¡Carga masiva completada!")
except Exception as e:
    print(f"\n❌ Error: {e}")