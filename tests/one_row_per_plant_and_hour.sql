-- Fails if the fact table has more than one row per plant and hour.
select plant_id, ts, count(*) as n
from {{ ref('fct_generation') }}
group by 1, 2
having count(*) > 1
