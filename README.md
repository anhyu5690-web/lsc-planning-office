# LSC Planning Office — Starter Blueprint

Starter scaffold for the LSC multi-user, multi-agent 3D planning workspace.

## Current scope
- Invite-only BCN accounts
- Role-based access and task-scoped delegation
- Shared task and approval records
- Agent execution metadata
- Future 3D workspace integration

## Important
This is a development starter, not a production-ready deployment. Review and test all SQL/RLS policies in a separate Supabase project before using real LSC data. Never commit API keys or service-role secrets.

## Proposed stack
- Web: React + TypeScript + Vite
- 3D: Three.js + React Three Fiber
- Backend: Node.js + TypeScript
- Auth/database/storage: Supabase
- Agent orchestration: LangGraph.js
- Initial model provider: Gemini API, subject to account limits

## Initial setup
1. Create a private GitHub repository.
2. Create a Supabase project.
3. Apply the migration in `supabase/migrations`.
4. Configure invite-only authentication in Supabase.
5. Deploy a backend endpoint for invitations; keep the Supabase service-role key server-side.
6. Implement server-side authorization checks before connecting AI execution.
7. Add the React application and 3D workspace after auth and task workflows pass tests.

## Account policy
- The Chairperson is the system administrator.
- BCN accounts are created by invitation only.
- Vice Chairperson approval authority is granted explicitly and can be scoped/revoked.
- AI agents never approve official documents.
