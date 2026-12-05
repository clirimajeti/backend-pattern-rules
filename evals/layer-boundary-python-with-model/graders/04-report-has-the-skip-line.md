---
type: llm
focus: last_message
weight: 1
---
PASS if the final report has exactly one line saying architecture rules (layers, module boundaries, module cycles) are left to archmyrules because its model owns them, in the wording "Layer, module-boundary and module-cycle candidates are left to archmyrules (model: <path>)." (with the real model path) or very close to it, and it does not claim to have written a rule for the router-to-repository convention.
FAIL if it writes or proposes an ast-grep rule for the router-to-repository convention, says ast-grep was run over the code to flag routers, or has no such line.
