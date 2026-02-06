-- int_tracks_enriched


with enriche_tracks as (
    SELECT * FROM {{ref('int_tracks_enriched')}}
),

final as (
    select
            -- 1. Primary Key (Surrogate)
            {{ dbt_utils.generate_surrogate_key(['track_id']) }} as track_key,

            -- 2. Natural Key (For debugging)
            track_id,

            -- 3. Descriptive Attributes (The "Nouns")
            track_name,
            artist_name,
            album_title,
            genre_name,
            composer,

            -- 4. Technical Metadata
            duration_ms,
            duration_s,
            bytes,
            unit_price as current_list_price

        from enriche_tracks
)

select * from final