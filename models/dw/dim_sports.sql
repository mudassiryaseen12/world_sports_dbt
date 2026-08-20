with dim_sports as (
    select * from {{ ref('stg_sports') }}
),
final as
(
    select 
          row_number() over (order by sport_id) as sport_id_sk,
             sport_id as sport_id_nk,
            sport_name,
            sport_type
    from dim_sports
)
select * from final