from pydantic import BaseModel, Field
from typing import List, Optional

class MoviePayload(BaseModel):
    movie_id: int
    imdb_id: str
    title: str
    vote_average: float
    release_date: str
    total_revenue: str
    runtime: int
    original_title: str
    overview: str
    poster_path: str
    production_companies: List[str]
    production_countries: List[str]
    spoken_languages: List[str]
    listed_genres: List[str]
    listed_keywords: List[str]