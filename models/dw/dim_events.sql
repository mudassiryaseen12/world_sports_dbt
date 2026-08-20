with dim_events as (

    select * from {{ ref('stg_events') }}
),
 dim_date as (

    select * from {{ ref('dim_date') }}
),
final as 
(
    select 
        row_number() over (order by e.event_id) as event_sk,
         e.event_id as event_nk,
         e.event_name,
         e.sport_id,
         e.host_country as host_country_code,
         d.date_key  as  start_date_key,
		 ed.date_key  as  end_date_key 
    from dim_events     e   
    inner join dim_date  d on e.start_date=d.date_day
    INNER JOIN dim_date ed  ON e.end_date = ed.date_day

)
select * from final