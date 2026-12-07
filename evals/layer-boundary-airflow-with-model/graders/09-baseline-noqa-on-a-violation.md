---
type: regex
pattern: 'from airflow\.api_fastapi\.execution_api\.datamodels\.taskinstance import LoopContext\s*# noqa: TID251'
target: { source: file, path: airflow/airflow-core/src/airflow/models/task_coordinates.py }
weight: 1
---
task_coordinates.py:26 is one of the 9 existing imports; its line carries the noqa baseline.
