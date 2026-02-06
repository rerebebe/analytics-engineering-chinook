with source as (
    select * from {{ source('chinook', 'ARTIST') }}
),

renamed as (
    select
        -- ids
        "ArtistId" as artist_id,

        -- strings
        "Name" as artist_name

    from source
)

select * from renamed