# World Sports dbt Project

World Sports is a dbt project that transforms sports competition data into an analytics-ready dimensional warehouse. It supports analysis of athletes, countries, sports, teams, events, sponsorships, and event results.

## Project Overview

The project follows a two-layer transformation pattern:

1. **Staging** cleans and standardizes data from the raw source tables.
2. **Data warehouse (`dw`)** builds reusable dimensions and fact tables for reporting and analysis.

The models are configured as tables. Staging models are written to the `staging` schema and warehouse models are written to the `dw` schema.

## Data Flow

CSV files in `seeds/` provide the project data for athletes, countries, events, results, sponsors, sports, and teams. These seed tables are exposed to dbt as the `raw` source. The staging models remove invalid keys and normalize selected text fields before the warehouse models add surrogate keys and relationships.

```text
seeds -> raw sources -> staging models -> warehouse dimensions and facts
```

## Models

### Staging

- `stg_athletes`
- `stg_countries`
- `stg_events`
- `stg_results`
- `stg_results_athletes`
- `stg_results_teams`
- `stg_sponsors`
- `stg_sports`
- `stg_teams`

### Warehouse

- `dim_athletes` - athlete attributes and surrogate keys
- `dim_countries` - country reference data
- `dim_date` - calendar dates used by event relationships
- `dim_events` - events, sports, host countries, and start/end date keys
- `dim_sports` - sport reference data
- `dim_teams` - team reference data and surrogate keys
- `fact_event_results` - event participation, ranking, medals, and participant links
- `fact_sponsorship` - sponsorship records for analytical reporting

The primary analytical fact is `fact_event_results`, with one record for each result. It links results to `dim_events`, `dim_athletes`, and `dim_teams` where applicable.

## Data Quality

Schema tests currently check:

- Uniqueness and non-nullness of key columns
- Relationships between athletes, countries, events, and teams
- Accepted gender values of `M` and `F`
- Required participant and result fields

## Getting Started

From the `world_sports_dbt` directory, configure the `world_sports_dbt` profile in your dbt profiles directory, then run:

```bash
dbt seed
dbt run
dbt test
```

To build the project and generate documentation in one command:

```bash
dbt build
dbt docs generate
dbt docs serve
```

## Project Structure

```text
models/
	staging/    Source-aligned cleaning and standardization
	dw/         Dimensional warehouse models
seeds/        Input CSV datasets
macros/       Reusable dbt macros
analyses/     Ad hoc analytical SQL
tests/        Custom data tests
snapshots/    Snapshot definitions
```

## Useful dbt Commands

```bash
dbt debug       # Validate the profile and warehouse connection
dbt seed        # Load CSV files into the target database
dbt run         # Build dbt models
dbt test        # Run schema and data tests
dbt build       # Run seeds, models, and tests according to dependencies
dbt docs serve   # Serve generated project documentation locally
```
