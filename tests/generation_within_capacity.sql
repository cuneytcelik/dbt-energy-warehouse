-- Fails if a plant produces more than its capacity allows.
select f.plant_id, f.ts, f.mwh, d.capacity_mw
from {{ ref('fct_generation') }} as f
join {{ ref('dim_plant') }} as d using (plant_id)
where f.mwh < 0 or f.mwh > d.capacity_mw
