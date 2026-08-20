with dim_countries as (

    select * from {{ ref('stg_countries') }}
),
final as 
(
    select 
         row_number() over (order by country_code) as country_id_sk,
        country_code,
        country_name,
        continent
    from dim_countries    
)
select * from final