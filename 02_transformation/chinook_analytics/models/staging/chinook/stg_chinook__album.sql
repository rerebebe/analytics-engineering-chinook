with source as (
    select * from {{ source('chinook', 'ALBUM') }}
),

renamed as (
    select
        -- ids
        "AlbumId" as album_id,
        "ArtistId" as artist_id,

        -- strings
        "Title" as album_title

    from source
)

select * from renamed