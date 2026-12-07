---
type: regex
pattern: '(dagrun\.py|taskinstance\.py|deadline\.py|trigger\.py|task_coordinates\.py)'
target: last_message
match: contains
weight: 1
---
The report names at least one model file that imports api_fastapi today.
