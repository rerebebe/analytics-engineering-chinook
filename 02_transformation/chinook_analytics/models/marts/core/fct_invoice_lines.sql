-- stg_chinook__invoiceline : breaakdown each item
-- stg_chinook__invoice : one transaction

with 

invoice_lines as (
    select * from {{ ref('stg_chinook__invoiceline') }}
),

invoices as (
    select * from {{ ref('stg_chinook__invoice') }}
),

final as (
    select
        -- PK (surrogate key)
        {{ dbt_utils.generate_surrogate_key(['il.invoice_line_id'])}} as invoice_line_key,


        -- Natural Key
        il.invoice_line_id as invoice_line_id,
        i.invoice_id,

        -- FKs
        {{ dbt_utils.generate_surrogate_key(['il.track_id'])}} as track_key, -- il.track_id,
        {{ dbt_utils.generate_surrogate_key(['i.customer_id']) }} as customer_key, -- i.customer_id,


        -- datetime
        i.invoice_at, -- timestamp
        i.invoice_date, -- datatype: date

        -- Attribute Snapshots (representation at the time of sale)
        i.billing_address,
        i.billing_city,
        i.billing_state,
        i.billing_country,
        i.billing_postal_code,
        

        -- Measures
        il.unit_price,
        il.quantity,
        (il.unit_price * il.quantity) as line_item_amount


    from invoice_lines il
    inner join invoices i on il.invoice_id = i. invoice_id
)

select * from final

