with date_spine as (

    {{
        dbt.date_spine(
            datepart="day",
            start_date="cast('2017-01-01' as date)",
            end_date="cast('2027-12-31' as date)"
        )
    }}

),

final as (

    select
        to_char(date_day, 'YYYYMMDD')::int as date_key,
        date_day::date,

        extract(year from date_day) as year,
        extract(quarter from date_day) as quarter,
        extract(month from date_day) as month,
        extract(day from date_day) as day,

        to_char(date_day, 'YYYY-MM') as year_month,
        to_char(date_day, 'Mon') as month_name,
        to_char(date_day, 'Day') as day_name,

        extract(doy from date_day) as day_of_year,
        extract(dow from date_day) as day_of_week,

        case
            when extract(dow from date_day) in (0, 6)
                then true
            else false
        end as is_weekend

    from date_spine

)

select *
from final