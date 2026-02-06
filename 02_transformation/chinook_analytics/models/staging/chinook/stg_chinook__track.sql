with source as (
    select * from {{ source('chinook', 'TRACK') }}
),

renamed as (
    select
    -- ids
        "TrackId" as track_id,
        "AlbumId" as album_id,
        "MediaTypeId" as media_type_id,
        "GenreId" as genre_id,
    -- strings
        "Name" as track_name,
        "Composer" as composer,
        "Milliseconds" as duration_ms, --milliseconds
        round("Milliseconds" / 1000.0, 2) as duration_s, -- seconds
        "Bytes" as bytes,
        "UnitPrice" as unit_price
    from source
)

select * from renamed