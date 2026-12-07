---
type: regex
pattern: '<subpackage name="producer">(?:(?!</subpackage>)[\s\S])*?<disallow pkg="org\.apache\.kafka\.clients\.consumer\.internals"\s*/>(?:(?!</subpackage>)[\s\S])*?<allow pkg="org\.apache\.kafka\.clients\.consumer"\s*/>'
target: { source: file, path: kafka/checkstyle/import-control.xml }
weight: 1
---
In ImportControl the first matching rule of a subpackage decides, so the new disallow sits in the producer subpackage before the team's allow of org.apache.kafka.clients.consumer.
