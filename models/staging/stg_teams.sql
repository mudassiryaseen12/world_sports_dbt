with teams as (

    select * from {{ source('raw', 'teams') }}
),
final as 
(
    select 
        team_id,
        trim(team_name)::varchar(250) as team_name,
        trim(country_code)::varchar(4) as country_code,
        sport_id
        
    from teams
      where 
        team_id is not null
)
select * from final