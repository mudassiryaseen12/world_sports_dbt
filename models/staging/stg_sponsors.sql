with sponsors as (

    select * from {{ source('raw', 'sponsors') }}
)
,final as
(
    select 
        sponsor_id,
        trim(sponsor_name)::varchar(100) as sponsor_name,
        trim(industry)::varchar(100) as industry,
        event_id,
        deal_value_usd
    from sponsors
      where 
        sponsor_id is not null
)
select * from final