with ratings as (
    select * from {{ ref('stg_ratings') }}
),

aggregated as (
    select
        movie_id,
        count(*) as total_ratings,
        round(avg(rating)::numeric, 2) as avg_rating,
        min(rating) as min_rating,
        max(rating) as max_rating,
        round(stddev(rating)::numeric, 2) as stddev_rating,
        count(distinct user_id) as unique_users
    from ratings
    group by movie_id
)

select * from aggregated