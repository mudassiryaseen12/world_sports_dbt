with dim_teams as (
    
    select * from {{ ref('stg_teams') }}
),final as (
    select 
          row_number ()  over (order by team_id) as team_sk,
          team_id as team_nk,
          team_name,
          country_code,
          sport_id
    from dim_teams      
) select * from final