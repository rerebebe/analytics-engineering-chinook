with 

fct_invoice_lines as (
  SELECT * from {{ ref('fct_invoice_lines') }}
),

dim_date as (
  SELECT * from {{ ref('dim_date') }}
),  

dim_tracks as (
  SELECT * from {{ ref('dim_tracks') }}
),

dim_customers as (
  SELECT * from {{ref('dim_customers')}}
),

final as (
  select
    -- from fact table
    f.invoice_line_key,
    f.invoice_id,
    f.invoice_date,
    f.unit_price,
    f.quantity,
    f.line_item_amount,

    -- from dim_date
    d.year_actual,
    d.month_of_year,
    d.month_name,
    d.quarter_actual,

    -- from dim_tracks
    t.track_name,
    t.artist_name,
    t.album_title,
    t.genre_name,

    -- from dim_customers
    c.full_name as customer_name,
    c.country as customer_country, 
    c.city as customer_city,
    c.state as customer_state


  from fct_invoice_lines f
  left join dim_date d on f.invoice_date = d.date_day
  left join dim_tracks t on f.track_key = t.track_key
  left join dim_customers c on f.customer_key = c.customer_key
)

select * from final