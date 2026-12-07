select
    r.result_key,
    r.season,
    r.round_num,
    r.driver_id,
    r.points as race_points,
    s.points as standings_points,
    s.wins as standings_wins,
    s.championship_position,
    sum(r.points) over (
        partition by r.season, r.driver_id
        order by r.round_num
    ) as season_points_to_date
from {{ ref('fct_race_results') }} as r
inner join {{ ref('fct_driver_standings') }} as s
    on r.season = s.season
   and r.driver_id = s.driver_id
