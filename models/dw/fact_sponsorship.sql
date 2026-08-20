
with  dim_date as (
    select * from {{ ref('dim_date') }}    
),
 dim_events as (
    select * from {{ ref('dim_events') }}
),
 stg_sponsors as (
    select * from {{ ref('stg_sponsors') }}
),
 final as (
    select 
            s.sponsor_id as sponsor_nk,
            row_number() over (order by s.sponsor_id) as sponsor_sk,
            e.event_sk,
            d.date_key as sponsorship_date_key,
            s.deal_value_usd   as sponsorship_amount
         

    from stg_sponsors  s
    left join dim_events   e on s.event_id=e.event_sk
    inner join dim_date  d on e.start_date_key=d.date_key
) 
select * from final