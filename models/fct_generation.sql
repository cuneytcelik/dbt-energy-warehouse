{{ config(materialized='incremental', unique_key=['plant_id', 'ts'], incremental_strategy='delete+insert') }}

-- Grain: one row per plant and hour.
select
    g.plant_id,
    g.ts,
    cast(g.ts as date) as day,
    g.mwh,
    p.price_eur_mwh,
    round(g.mwh * p.price_eur_mwh, 2) as revenue_eur
from {{ ref('stg_generation') }} as g
left join {{ ref('raw_prices') }} as p using (ts)
{% if is_incremental() %}
-- Reload the last two days, so late corrections are picked up.
where g.ts >= (select max(ts) - interval 2 day from {{ this }})
{% endif %}
