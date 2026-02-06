with fact_sales as (
    select * from {{ ref('fct_invoice_lines') }}
),

dim_date as (
    select * from {{ ref('dim_date') }}
),

monthly_sales as (
    select
        d.year_actual,
        d.month_of_year,
        d.month_name,
        sum(f.line_item_amount) as total_revenue,
        count(distinct f.customer_key) as unique_customers
    from fact_sales f
    right join dim_date d on f.invoice_date = d.date_day
    where d.year_actual between 2021 and 2025
    group by 1, 2, 3
),

final as (
    select
        *,
        lag(total_revenue) over (order by year_actual, month_of_year) as prev_month_revenue,
        (total_revenue - lag(total_revenue) over (order by year_actual, month_of_year)) / 
            nullif(lag(total_revenue) over (order by year_actual, month_of_year), 0) as mom_growth,
        concat(round(mom_growth * 100, 1), '%') as mom_growth_pct
    from monthly_sales
)

select * from final


