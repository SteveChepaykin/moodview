from qdrant_client import QdrantClient, models
from sentence_transformers import SentenceTransformer
import pandas as pd
import ast
from tqdm import tqdm

def prepare_embed_string(text):
    return 'query: ' + text

COLLECTION_NAME = "moodview_movies"
BATCH_SIZE = 32
points = []

client_conn = QdrantClient(url='http://localhost:6333')

model = SentenceTransformer('intfloat/multilingual-e5-base')

VECTOR_DIMENSION = model.get_embedding_dimension()

if not client_conn.collection_exists(COLLECTION_NAME):
    client_conn.create_collection(
        collection_name=COLLECTION_NAME,
        vectors_config=models.VectorParams(
            size=VECTOR_DIMENSION, 
            distance=models.Distance.COSINE
        )
    )

df = pd.read_csv('embedding_dataset.csv')

for i in tqdm(range(0, len(df), BATCH_SIZE)):
    batch_df = df.iloc[i:i+BATCH_SIZE]
    
    texts_to_embed = batch_df['embedding'].apply(lambda x: prepare_embed_string(x)).tolist()
    embeddings = model.encode(texts_to_embed)
    
    for idx, (_, row) in enumerate(batch_df.iterrows()):
        try:
            genres = ast.literal_eval(row['combined_genres'])
            keywords = ast.literal_eval(row['combined_keywords'])
            production_companies = ast.literal_eval(row['production_companies'])
            production_countries = ast.literal_eval(row['production_countries'])
        except (ValueError, SyntaxError):
            genres = [row['combined_genres']]
            keywords = [row['combined_keywords']]
            production_companies = [row['production_companies']]
            production_countries = [row['production_countries']]

        payload = {
            'id': row['id'],
            'imdb_id': row['imdb_id'],
            'title': row['title'],
            'vote_average': float(row['vote_average']),
            'release_date': str(row['release_date']),
            'total_revenue': str(row['revenue']),
            'runtime': int(row['runtime']),
            'original_title': row['original_title'],
            'overview': row['overview'],
            'poster_path': str(row['poster_path']),
            'production_companies': production_companies,
            'prodution_countries': production_countries,
            'spoken_languages': row['spoken_languages'],
            'listed_genres': genres,
            'listed_keywords': keywords 
        },
        
        point_id = int(row['id']) 
        
        points.append(
            models.PointStruct(
                id=point_id,
                vector=embeddings[idx].tolist(),
                payload=payload
            )
        )
        
    client_conn.upsert(collection_name=COLLECTION_NAME, points=points)
    points = []

print(f"Successfully loaded {len(df)} movies into Qdrant!")