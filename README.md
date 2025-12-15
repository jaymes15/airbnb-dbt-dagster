## Airbnb dbt + Dagster Project

This repo contains a dbt project (`airbnd_project`) for modeling Airbnb data in Snowflake, plus a Dagster project (`airbnb_dagster`) that orchestrates dbt runs.

### Prerequisites

- Python 3.12 (or compatible)
- Access to Snowflake with the `profiles.yml` credentials configured

### Setup

```bash
cd airbnd_project
python -m venv dia2_env
source dia2_env/bin/activate
pip install -r requirements.txt
```

Install dbt packages:

```bash
dbt deps
```

### Running dbt

- Test connection:

```bash
dbt debug
```

- Build all models and tests:

```bash
dbt build
```

### Running Dagster (local)

From the Dagster project directory:

```bash
cd airbnd_project/airbnb_dagster
dagster dev
```

Then open `http://127.0.0.1:3000` in a browser to access the Dagster UI and trigger the `airbnb_dbt_assets` job, which runs `dbt build` against this project.


