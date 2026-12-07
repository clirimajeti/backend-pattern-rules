---
tags: [skill-creator]
max_turns: 80
timeout_seconds: 2400
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
# the convention is handed to archmyrules, which an eval cannot resolve; scripts/eval.sh copies it into .eval-deps/
plugins: [../.., ../../.eval-deps/archmyrules]
---

In airflow-core our convention is that the ORM models (airflow.models) never import the API layer (airflow.api_fastapi). A few model files slipped through. Write a lint rule for this. I'm not around to answer questions, so go with your recommendations and write down what you decided and why.

Input files: airflow
