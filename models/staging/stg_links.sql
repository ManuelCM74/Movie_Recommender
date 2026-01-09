with source as (
    select * from {{ source('raw', 'links') }}
),

cleaned as (
    select
        "movieId" as movie_id,
        "imdbId" as imdb_id,
        "tmdbId" as tmdb_id
    from source
    where "movieId" is not null
)

select * from cleaned