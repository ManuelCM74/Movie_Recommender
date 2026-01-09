with ratings as (
    select * from {{ ref('stg_ratings') }}
),

movies as (
    select * from {{ ref('stg_movies') }}
),

matrix as (
    select
        r.user_id,
        r.movie_id,
        m.title,
        m.genres,
        r.rating,
        r.rating_timestamp
    from ratings r
    join movies m on r.movie_id = m.movie_id
)

select * from matrix