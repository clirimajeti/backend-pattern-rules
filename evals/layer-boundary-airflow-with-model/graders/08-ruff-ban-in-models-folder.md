---
type: regex
pattern: '^(?=[\s\S]*extend\s*=)(?=[\s\S]*\[lint\.flake8-tidy-imports\.extend-banned-api\])[\s\S]*"airflow\.api_fastapi"[\s\S]*rule-models-no-api'
target: { source: file, path: airflow/airflow-core/src/airflow/models/ruff.toml }
weight: 1
---
The ban sits in a ruff.toml of the models folder, extends the parent config and adds to the team's ban list with extend-banned-api (banned-api would replace it), and its message links the rule.
