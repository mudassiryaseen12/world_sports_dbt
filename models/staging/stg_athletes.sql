with athletes as (  

   select * from {{ source('raw', 'athletes') }}

),
final as 
(

    select 
        athlete_id,
        trim(first_name)::varchar(50) as first_name,
        trim(last_name)::varchar(50) as last_name,
        trim(country_code)::varchar(4) as country_code,
        sport_id,
        date_of_birth,
        trim(gender)::varchar(1) as gender
    from athletes
      where 
        athlete_id is not null
)
select * from final 

