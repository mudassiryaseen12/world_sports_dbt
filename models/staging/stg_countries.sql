with countries as (

   select *  from {{ source('raw', 'countries') }}
),
final as
(

    select 
        trim(country_code)::varchar(4) as country_code,
        trim(country_name)::varchar(100) as country_name,
        trim(continent)::varchar(50) as continent
    from countries
      where 
        country_code is not null    
)
select * from final