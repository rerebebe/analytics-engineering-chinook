with 

-- 1. IMPORT CTEs
tracks as (
    select 
        track_id,
        track_name,
        album_id,
        media_type_id,
        genre_id,
        composer,
        duration_ms,
        duration_s,
        bytes,
        unit_price
    from {{ ref('stg_chinook__track') }}
),

albums as (
    select 
        album_id,
        artist_id,
        album_title
    from {{ ref('stg_chinook__album') }}
),

artists as (
    select 
        artist_id,
        artist_name
    from {{ ref('stg_chinook__artist') }}
),

genres as (
    select 
        genre_id,
        genre_name
    from {{ ref('stg_chinook__genre') }}
),

-- 2. LOGIC CTE
enriched as (
    select
        -- primary key
        t.track_id,

        -- track info
        t.track_name,
        t.composer,
        t.duration_ms,
        t.duration_s,
        t.bytes,
        t.unit_price,

        -- parent info
        al.album_title,
        ar.artist_name,
        g.genre_name

    from tracks t
    left join albums al on t.album_id = al.album_id
    left join artists ar on al.artist_id = ar.artist_id
    left join genres g on t.genre_id = g.genre_id
)

-- 3. FINAL SELECT
select * from enriched