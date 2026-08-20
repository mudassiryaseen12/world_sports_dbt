with dim_athletes as (

    select * from {{ ref('stg_athletes') }}
),final as (
    select 
          row_number() over (order by athlete_id) as athlete_sk,
          athlete_id  as athlete_id_nk,
          first_name,
          last_name,
          country_code,
          sport_id,
          date_of_birth,
          gender
    from dim_athletes      
) select * from final