with movies as (
    select * from {{ ref('stg_movies') }}
),

genres_split as (
    select
        movie_id,
        unnest(string_to_array(genres, '|')) as genre
    from movies
    where genres is not null
      and genres != '(no genres listed)'
)

select * from genres_split