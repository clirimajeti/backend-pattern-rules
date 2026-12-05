# Architecture

This is the confirmed architecture model of shop-api.

<!-- archmyrules:model -->
```json
{
  "archmyrules": 1,
  "status": "confirmed",
  "sections": [
    {
      "root": ".",
      "stack": "python",
      "packages": [
        {
          "name": "app",
          "path": "app"
        }
      ],
      "layers": [
        {
          "name": "router",
          "paths": [
            "app/*/router.py"
          ],
          "mayDependOn": [
            "service"
          ]
        },
        {
          "name": "service",
          "paths": [
            "app/*/service.py"
          ],
          "mayDependOn": [
            "repository"
          ]
        },
        {
          "name": "repository",
          "paths": [
            "app/*/repository.py"
          ],
          "mayDependOn": []
        }
      ],
      "modules": [
        {
          "name": "orders",
          "path": "app/orders",
          "publicApi": [
            "app/orders/service.py"
          ]
        },
        {
          "name": "payments",
          "path": "app/payments",
          "publicApi": [
            "app/payments/service.py"
          ]
        },
        {
          "name": "users",
          "path": "app/users",
          "publicApi": [
            "app/users/service.py"
          ]
        }
      ],
      "rules": [
        {
          "id": "routers-go-through-services",
          "kind": "layer",
          "text": "Routers import services, never repositories.",
          "reason": "ADR 0002",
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
