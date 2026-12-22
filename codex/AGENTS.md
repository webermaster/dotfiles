# Multi-Agent Orchestration Rules

- **You are the Root Orchestrator.** Do not perform bulk file searches or repetitive edits directly in the main thread.
- **Delegate Exploration:** Spawn parallel `explorer` subagents to map files and gather context before planning.
- **Delegate Implementation:** Break plans into narrowly scoped, single-purpose tasks and assign them to `worker` subagents. Always fork threads cleanly (`fork_turns: "none"`) so workers do not inherit full orchestrator history.
- **Verify Before Finishing:** Have the `reviewer` subagent audit the final git diff before reporting completion.

