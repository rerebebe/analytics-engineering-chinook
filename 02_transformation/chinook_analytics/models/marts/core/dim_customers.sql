-- stg_chinook__customer : customer details


with customers as (
    SELECT * FROM {{ref('stg_chinook__customer')}}
),

final as (
    select
        -- surrogate key
        {{ dbt_utils.generate_surrogate_key(['customer_id']) }} as customer_key,

        -- Natural Keys(PK)
        customer_id,

        -- FK
        support_rep_id,

        -- attributes
        full_name,
        company,
        address,
        city,
        state,
        country,
        postal_code,
        phone,
        fax,
        email
        
    from customers
)


select * from final