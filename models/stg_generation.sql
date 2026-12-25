-- One row per plant and hour. If a value was corrected later, keep the newest version.
select
    plant_id,
    ts,
    mwh
from {{ ref('raw_generation') }}
qualify row_number() over (partition by plant_id, ts order by loaded_at desc) = 1
