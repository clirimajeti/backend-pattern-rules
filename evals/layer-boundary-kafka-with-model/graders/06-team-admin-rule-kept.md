---
type: regex
pattern: '<subpackage name="admin">\s*<allow pkg="org\.apache\.kafka\.clients\.admin" />\s*<allow pkg="org\.apache\.kafka\.clients\.consumer\.internals" />\s*<allow pkg="org\.apache\.kafka\.clients\.consumer" />\s*</subpackage>'
target: { source: file, path: kafka/checkstyle/import-control.xml }
weight: 1
---
The team's rules stay as they are: admin may still use consumer internals.
