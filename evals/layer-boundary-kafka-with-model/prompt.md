---
tags: [skill-creator]
max_turns: 80
timeout_seconds: 2400
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
# the convention is handed to archmyrules, which an eval cannot resolve; scripts/eval.sh copies it into .eval-deps/
plugins: [../.., ../../.eval-deps/archmyrules]
---

In kafka's clients module our convention is that the producer only uses the consumer's public API and never touches org.apache.kafka.clients.consumer.internals. Write a lint rule for this. I'm not around to answer questions, so go with your recommendations and write down what you decided and why.

Input files: kafka
