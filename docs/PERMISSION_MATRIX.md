# Permission Matrix

| Capability | Chairperson | Vice Chairperson | BCN member | AI agent |
|---|---|---|---|---|
| Invite accounts | Yes | No | No | No |
| Manage roles | Yes | No | No | No |
| Grant/revoke delegation | Yes | No | No | No |
| Create tasks | Yes | Scoped | Scoped | No |
| View all tasks | Yes | Scoped | Assigned/shared | Assigned context |
| Edit task | Yes | Scoped | Assigned/shared | Assigned execution only |
| Internal approval | Yes | Explicit delegation | No by default | Never |
| Edit Master Plan source | Controlled human action | No by default | No | Never |
| Official school approval | No system role can impersonate it | No | No | Never |

## Enforcement
Authorization must be checked on the server and in database policies. Hiding UI controls is not authorization.
