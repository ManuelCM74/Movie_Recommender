with ratings as (
    select * from {{ ref('stg_ratings') }}
),

genres as (
    select * from {{ ref('int_movie_genres') }}
),

user_genre_ratings as (
    select
        r.user_id,
        g.genre,
        count(*) as movies_rated,
        round(avg(r.rating)::numeric, 2) as avg_rating,
        sum(case when r.rating >= 4.0 then 1 else 0 end) as high_rated_count
    from ratings r
    join genres g on r.movie_id = g.movie_id
    group by r.user_id, g.genre
)

select * from user_genre_ratings