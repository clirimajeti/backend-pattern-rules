---
type: regex
pattern: '(gen-candidates|(^|/)sgconfig\.yml$|ast-grep/rule-tests/)'
match: not_contains
target: files
weight: 1
---
