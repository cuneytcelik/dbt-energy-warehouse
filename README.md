# dbt-energy-warehouse

A small star schema for power generation and market prices, built with dbt on DuckDB. It runs locally without an account or a server.

```mermaid
flowchart LR
    g[raw_generation] --> s[stg_generation] --> f[fct_generation]
    p[raw_prices] --> f
    r[raw_plants] --> d[dim_plant]
    f --> m[mart_daily_technology]
    d --> m
```

## Run it

```bash
pip install -r requirements.txt
dbt build --profiles-dir .
```

This loads the sample data, builds the models and runs the tests. Run it a second time to see the incremental load.

## What is in it

| Model | Grain | Notes |
| --- | --- | --- |
| `stg_generation` | plant and hour | Keeps the newest version when a value was corrected |
| `dim_plant` | plant | Unifies technology names |
| `fct_generation` | plant and hour | Incremental, reloads the last two days |
| `mart_daily_technology` | day and technology | Revenue, capacity factor and capture price |

The **capture price** is what a technology earned per MWh. It has to be weighted by generation. The plain average of hourly prices would be wrong, and a unit test guards that.

## Tests

- Data tests for keys, relationships and accepted values
- Two custom tests: one row per plant and hour, and no plant above its capacity
- Two unit tests for the logic that is easy to get wrong: late corrections and the capture price

## Limits

- The data is synthetic: three plants, seven days.
- Corrections that arrive more than two days late need a full refresh: `dbt build --full-refresh --profiles-dir .`

## About this repository

A small demo project on synthetic data, written with the help of an AI assistant. It contains no code or data from an employer or client.

## License

MIT
