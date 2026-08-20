with stg_results as (
    select * from {{ ref('stg_results') }}
),
 dim_athletes as (
    select * from {{ ref('dim_athletes') }}
),
 dim_events as (
    select * from {{ ref('dim_events') }}
),
 dim_teams as (
    select * from {{ ref('dim_teams') }}
),
 final as (
    select 
            r.result_id as result_id_nk,
            row_number() over (order by result_id) as result_id_sk,
            e.event_sk,
            r.participant_type,
            a.athlete_sk,
            t.team_sk,
            r.final_rank,
            r.medal,
            e.start_date_key,
            e.end_date_key

    from stg_results  r
    left join dim_athletes a  on  r.athlete_id=a.athlete_id_nk
    left join dim_teams t on r.team_id=t.team_nk
    left join dim_events   e on r.event_id=e.event_sk
) 
select * from final