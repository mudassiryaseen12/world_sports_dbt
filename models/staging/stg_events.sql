with events as (

    select * from {{ source('raw', 'events') }}
),
final as
(

    select 
        event_id,
        trim(event_name)::varchar(100) as event_name,
        sport_id,
        host_country::varchar(4) as host_country,
        start_date,
        end_date
    from events
      where 
        event_id is not null
)
select * from final