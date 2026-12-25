select
    plant_id,
    plant_name,
    lower(technology) as technology,
    capacity_mw,
    lower(technology) in ('solar', 'wind') as is_renewable
from {{ ref('raw_plants') }}
