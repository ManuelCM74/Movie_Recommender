with source as (
    select * from {{ source('raw', 'tags') }}
),

cleaned as (
    select
        "userId" as user_id,
        "movieId" as movie_id,
        tag,
        timestamp as tag_timestamp
    from source
    where "userId" is not null
      and "movieId" is not null
)

select * from cleaned