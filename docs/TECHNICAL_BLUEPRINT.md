# Technical Blueprint 1.0

## Architecture
- Web client: React + TypeScript + Vite
- 3D rendering: Three.js + React Three Fiber
- Backend: Node.js + TypeScript
- Identity and data: Supabase Auth + PostgreSQL + Storage
- Authorization: RBAC + task-scoped delegation + Row Level Security
- Orchestration: LangGraph.js
- AI provider adapter: Gemini initially; provider-independent interface
- Documents: DOCX/PDF generation service

## Core services
1. Identity and invitation service
2. Authorization service
3. Task management service
4. Agent orchestration service
5. Document service
6. Notification service
7. Audit logging service

## Agent roles
00 Executive Coordination
01 Planning Intake
02 Strategic Analysis
03 Research & Information
04 Program Design
05 Academic & Content
06 Operations Planning
07 Human Resources Planning
08 Budget & Finance
09 Risk Management & Compliance
10 Documentation & Administration
11 Quality Assurance & Audit

## Non-functional requirements
- Secrets remain server-side.
- Every agent run has a unique run ID and audit trail.
- Agent outputs are drafts until human approval.
- Master Plan source records are immutable to agents.
- Store source references and uncertainty markers.
- Use provider adapters to avoid vendor lock-in.
- Support graceful failure, retries, and resumable workflows.
