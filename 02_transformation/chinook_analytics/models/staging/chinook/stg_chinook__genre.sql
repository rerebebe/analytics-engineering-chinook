with source as (
    select * from {{ source('chinook', 'GENRE') }}
),

renamed as (
    select
        -- ids
        "GenreId" as genre_id,

        -- strings
        "Name" as genre_name

    from source
)

select * from renamed