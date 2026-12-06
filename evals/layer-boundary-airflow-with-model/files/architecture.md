# Architecture

This is the confirmed architecture model of airflow-core.

<!-- archmyrules:model -->
```json
{
  "archmyrules": 1,
  "status": "confirmed",
  "sections": [
    {
      "root": "airflow-core",
      "stack": "python",
      "packages": [],
      "layers": [
        {
          "name": "api_fastapi",
          "paths": [
            "src/airflow/api_fastapi/**"
          ],
          "mayDependOn": [
            "models"
          ]
        },
        {
          "name": "models",
          "paths": [
            "src/airflow/models/**"
          ],
          "mayDependOn": []
        }
      ],
      "modules": [],
      "rules": [
        {
          "id": "models-no-api",
          "kind": "layer",
          "text": "airflow.models must not import airflow.api_fastapi.",
          "reason": "The models are the storage layer; the API is built on them, so a model importing the API ties storage to one API version.",
          "tool": "import-linter",
          "source": "doc",
          "violations": []
        }
      ],
      "conflicts": []
    }
  ]
}
```
<!-- /archmyrules:model -->
