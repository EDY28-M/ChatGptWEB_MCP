---
name: security-review
description: Audit a diff or codebase for security vulnerabilities: auth/IDOR, privilege escalation, injection, exposed secrets, unsafe CORS/uploads, and missing validation.
---

# Security Review (`/security-review`)

1. Inspect trust boundaries: auth/JWT verification, role guards, object ownership checks (IDOR), request validation, SQL/shell queries, file uploads, CORS, and `.env`/secret files.
2. For every finding, provide:
   - Exact `file:line`
   - Concrete exploit or failure scenario
   - Minimal fix that closes the hole without breaking legitimate callers
3. Verify secret files (keys, `.env`, service accounts) are excluded in `.gitignore`.
