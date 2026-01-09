with movies as (
    select * from {{ ref('stg_movies') }}
),

ratings_agg as (
    select * from {{ ref('int_movie_ratings_agg') }}
),

links as (
    select * from {{ ref('stg_links') }}
),

final as (
    select
        m.movie_id,
        m.title,
        m.genres,
        
        -- Links externos
        l.imdb_id,
        l.tmdb_id,
        
        -- Métricas de ratings
        coalesce(r.total_ratings, 0) as total_ratings,
        r.avg_rating,
        r.min_rating,
        r.max_rating,
        r.stddev_rating,
        r.unique_users,
        
        -- Clasificación de popularidad
        case
            when r.total_ratings >= 1000 then 'Muy Popular'
            when r.total_ratings >= 100 then 'Popular'
            when r.total_ratings >= 10 then 'Moderado'
            else 'Poco conocida'
        end as popularity_level,
        
        -- Clasificación de calidad
        case
            when r.avg_rating >= 4.0 then 'Excelente'
            when r.avg_rating >= 3.5 then 'Muy Buena'
            when r.avg_rating >= 3.0 then 'Buena'
            when r.avg_rating >= 2.5 then 'Regular'
            else 'Baja'
        end as quality_level
        
    from movies m
    left join ratings_agg r on m.movie_id = r.movie_id
    left join links l on m.movie_id = l.movie_id
)

select * from final