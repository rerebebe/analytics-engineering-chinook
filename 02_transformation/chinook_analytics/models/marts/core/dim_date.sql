with date_dimension as (
    {{ dbt_date.get_date_dimension("2010-01-01", "2025-12-31") }}
)

select
    date_day, -- ex. 2021-03-15
    day_of_week, -- ex. 1
    day_of_week_name, -- ex. 'Monday'
    day_of_month, -- ex. 15
    month_of_year, -- ex. 3
    month_name, -- ex. 'March'
    quarter_of_year as quarter_actual, -- ex. 1
    year_number as year_actual, -- ex. 2021

    case 
        when month_of_year in (12, 1, 2) then 'Winter'
        when month_of_year in (3, 4, 5) then 'Spring'
        when month_of_year in (6, 7, 8) then 'Summer'
        else 'Autumn'
    end as season
from date_dimension