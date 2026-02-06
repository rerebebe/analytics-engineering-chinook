with source as (
    select * from {{ source('chinook', 'INVOICE') }}
),

renamed as (
    select
        -- ids
        "InvoiceId" as invoice_id,
        "CustomerId" as customer_id,

        -- dates
        "InvoiceDate"::timestamp as invoice_at, -- originally datetime
        "InvoiceDate"::date as invoice_date, -- DAY only

        -- strings
        "BillingAddress" as billing_address,
        "BillingCity" as billing_city,
        "BillingState" as billing_state,
        "BillingCountry" as billing_country,
        "BillingPostalCode" as billing_postal_code,

        -- numbers
        "Total"::decimal(16, 2) as total_amount

    from source
)

select * from renamed