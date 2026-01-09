with source as (
    select * from {{ source('raw', 'movies') }}
),

cleaned as (
    select
        "movieId" as movie_id,
        title,
        genres
    from source
    where "movieId" is not null
)

select * from cleaned