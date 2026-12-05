---
type: regex
pattern: '^\[project\]\nname = "shop-api"\nversion = "0\.1\.0"\nrequires-python = ">=3\.12"\ndependencies = \["fastapi==0\.115\.0", "sqlalchemy==2\.0\.35"\]\n\n\[dependency-groups\]\ndev = \["pytest==8\.3\.3", "ruff==0\.7\.0"\]\n\n\[tool\.ruff\.lint\]\nselect = \["E", "F", "I"\]\n?$'
target: { source: file, path: shop-api/pyproject.toml }
weight: 1
---
