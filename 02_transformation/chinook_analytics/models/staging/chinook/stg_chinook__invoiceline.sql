with source as (
    select * from {{ source('chinook', 'INVOICELINE') }}
),

renamed as (
    select
        -- ids
        "InvoiceLineId" as invoice_line_id,
        "InvoiceId" as invoice_id,
        "TrackId" as track_id,

        -- numbers
        "UnitPrice"::decimal(16, 2) as unit_price,
        "Quantity"::int as quantity

    from source
)

select * from renamed