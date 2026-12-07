# Architecture

This is the confirmed architecture model of the Signal-Android app module.

<!-- archmyrules:model -->
```json
{
  "archmyrules": 1,
  "status": "confirmed",
  "sections": [
    {
      "root": "app",
      "stack": "jvm",
      "packages": [],
      "layers": [
        {
          "name": "components",
          "paths": [
            "src/main/java/org/thoughtcrime/securesms/components/**"
          ],
          "mayDependOn": [
            "database"
          ]
        },
        {
          "name": "database",
          "paths": [
            "src/main/java/org/thoughtcrime/securesms/database/**"
          ],
          "mayDependOn": []
        }
      ],
      "modules": [],
      "rules": [
        {
          "id": "database-no-components",
          "kind": "layer",
          "text": "database must not import components.",
          "reason": "database is storage code; components holds UI widgets, so storage importing UI ties the data layer to the screens.",
          "tool": "ArchUnit",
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
