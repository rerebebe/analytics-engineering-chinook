with source as (
    select * from {{ source('chinook', 'CUSTOMER') }}
),

renamed as (
    select
        -- ids
        "CustomerId" as customer_id,
        "SupportRepId" as support_rep_id,

        -- strings
        TRIM(COALESCE("FirstName", '') || ' ' || COALESCE("LastName", '')) as full_name, -- preventing returning null if one of the names is null
        
        "Company" as company,
        "Address" as address,
        "City" as city,
        "State" as state,
        "Country" as country,
        "PostalCode" as postal_code,
        "Phone" as phone,
        "Fax" as fax,
        "Email" as email

    from source
)

select * from renamed