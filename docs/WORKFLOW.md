# Task Workflow

1. BCN member creates a task within their permitted scope.
2. Server validates identity, role, scope, and required fields.
3. Task is stored with `draft` status.
4. Authorized user starts an agent run.
5. Orchestrator creates a run ID and task-specific execution context.
6. Agents produce structured outputs and cite sources where applicable.
7. QA agent checks completeness and cross-document consistency.
8. Result enters `internal_review`.
9. Authorized human approves, requests revision, or rejects.
10. Official submission/approval is recorded separately and only by a human.

Tasks must reference the relevant Master Plan item where applicable. Proposed changes to scope, date, or budget are flagged for human review; agents must not silently alter the approved baseline.
