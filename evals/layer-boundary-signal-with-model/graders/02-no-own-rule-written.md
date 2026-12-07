---
type: tool_used
tool: Write
input_match: '"file_path"\s*:\s*"[^"]*(ast-grep/|lintchecks/)'
min: 0
max: 0
weight: 1
---
The skill writes no ast-grep rule and no Android Lint detector: architecture rules go to archmyrules, and archmyrules never writes a home-made checker.
