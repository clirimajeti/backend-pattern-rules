---
type: regex
pattern: '"id":\s*"producer-no-consumer-internals"[^}]*"tool":\s*"[^"]*([Cc]heckstyle|ImportControl)'
target: { source: file, path: kafka/docs/architecture.md }
weight: 1
---
The model's rule now names the tool that enforces it.
