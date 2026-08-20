with sports as (

    select * from {{ source('raw', 'sports') }}
),final as 
(
    select 
        sport_id,
        trim(sport_name)::varchar(100) as sport_name,
        trim(sport_type)::varchar(50) as sport_type
    from sports
      where 
        sport_id is not null
)
select * from final