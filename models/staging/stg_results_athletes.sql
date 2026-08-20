with results as (

    select * from {{ source('raw', 'results') }}
),
final as
(
    select 
        result_id,
        event_id,
        participant_type,
        athlete_id,
        final_rank,
        trim(medal)::varchar(10) as medal

     from results
      where 
        result_id is not null
        and athlete_id is not  null  
)
select * from final



 
