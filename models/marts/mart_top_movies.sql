with movies_enriched as (
    select * from {{ ref('mart_movies_enriched') }}
),

ranked as (
    select
        movie_id,
        title,
        genres,
        total_ratings,
        avg_rating,
        popularity_level,
        quality_level,
        
        -- Score ponderado (rating * log(num_ratings))
        round((avg_rating * log(greatest(total_ratings, 1)))::numeric, 2) as weighted_score,
        
        -- Rankings
        row_number() over (order by avg_rating desc, total_ratings desc) as rank_by_rating,
        row_number() over (order by total_ratings desc) as rank_by_popularity,
        row_number() over (order by (avg_rating * log(greatest(total_ratings, 1))) desc) as rank_by_weighted
        
    from movies_enriched
    where total_ratings >= 10  -- Filtrar películas con pocos ratings
)

select * from ranked