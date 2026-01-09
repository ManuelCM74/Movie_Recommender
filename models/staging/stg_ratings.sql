with source as (
    select * from {{ source('raw', 'ratings') }}
),

cleaned as (
    select
        "userId" as user_id,
        "movieId" as movie_id,
        rating,
        timestamp as rating_timestamp
    from source
    where "userId" is not null
      and "movieId" is not null
)

select * from cleaned