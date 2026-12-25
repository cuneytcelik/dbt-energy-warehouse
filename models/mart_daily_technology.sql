select
    f.day,
    d.technology,
    sum(f.mwh) as mwh,
    sum(f.revenue_eur) as revenue_eur,
    sum(f.revenue_eur) / nullif(sum(f.mwh), 0) as capture_price_eur_mwh,
    sum(f.mwh) / (sum(d.capacity_mw)) as capacity_factor
from {{ ref('fct_generation') }} as f
join {{ ref('dim_plant') }} as d using (plant_id)
group by 1, 2
