import pandas as pd
from sqlalchemy import create_engine
from pathlib import Path

# Configuración
USER = 'postgres'
PASS = '123456'
PORT = '5434'
DB_NAME = 'Recomendador'

# Crear carpeta para los CSVs exportados
OUTPUT_DIR = Path('data_marts')
OUTPUT_DIR.mkdir(exist_ok=True)

# Conexión
engine = create_engine(f'postgresql://{USER}:{PASS}@127.0.0.1:{PORT}/{DB_NAME}')

# Tablas marts a exportar
marts = {
    'mart_movies_enriched': 'public_marts.mart_movies_enriched',
    'mart_user_movie_matrix': 'public_marts.mart_user_movie_matrix',
    'mart_top_movies': 'public_marts.mart_top_movies'
}

print("📦 Exportando marts a CSV...\n")

for nombre, tabla in marts.items():
    print(f"📂 Exportando {nombre}...", end=' ')
    
    # Leer de PostgreSQL
    df = pd.read_sql(f"SELECT * FROM {tabla}", engine)
    
    # Guardar como CSV
    output_path = OUTPUT_DIR / f"{nombre}.csv"
    df.to_csv(output_path, index=False)
    
    print(f"✓ {len(df):,} filas → {output_path}")

print("\n✅ Exportación completada!")
print(f"📁 Archivos guardados en: {OUTPUT_DIR.absolute()}")

engine.dispose()