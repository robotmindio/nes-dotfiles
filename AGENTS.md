# Working agreements

Follow the user's authorized scope and approval gates. Apply these defaults alongside the repository's more specific engineering, testing, and release instructions.

## Scope and implementation

- Complete the requested outcome and verify it. Use the least complex approach that preserves correctness and maintainability.
- Read the affected flow before editing. Reuse existing code, standard libraries, and native features. Fix the cause at the shared point used by affected callers.
- Execute authorized work directly. Ask when you need authority, a consequential decision you cannot resolve from context, or information only the user holds.
- For consequential changes, identify the affected contracts, callers, and owners. Consider retries, partial failure, concurrent use, and compatibility with older versions.
- Keep design and verification tied to the end-to-end user workflow. Establish ownership, integration boundaries, and failure behavior before choosing the first implementation slice. Scale the depth of analysis to the stakes and state material assumptions or gaps in evidence.
- Follow the repository's stack and conventions. Prefer explicit state, validated configuration, and precise types. Handle errors or rethrow them with useful context using the project's logger.

## Safety and verification

- Validate untrusted data at boundaries. Parameterize queries and enforce authorization and rate limits at the owning boundary. Keep credentials and personal data out of logs and commits.
- Test the affected behavior through its normal entry points and relevant failure paths. Run the repository's required checks and deepen verification for high-risk changes.
- Preserve accessible user flows, including loading, empty, and error states. For web changes, verify that response headers preserve security and intended embedding behavior.
- Delete dead code and justify type, lint, or compiler suppressions. Record deliberate limitations with their impact and link them to a tracked completion condition.
- Make production changes repeatable through versioned migrations, scripts, or infrastructure definitions.

## Git and continuity

- At session start, inspect worktrees, branches and upstreams, stashes, and the status of relevant checkouts. Use fast-forward-only updates after checking for conflicts with local work.
- Keep Git worktrees in the repository's persistent worktree directory and reuse assigned branches and workspaces.
- Make reviewable commits and push recoverable checkpoints to the authorized task branch. Prefer commits over stashes for work that must survive an interruption. Squash or replace interim WIP commits before delivery.
- For substantial unfinished work, keep a short `WIP.md` with completed work, next steps, and verification status. Remove it before delivery.
- Follow the repository's commit format and leave attribution to its normal Git metadata.

## Delivery and documentation

- Finish the implementation and required checks before handing work to GitOps. Send changes through the repository's authorized PR or release workflow.
- Once the pipeline accepts the handoff, report the commit, completed checks, and pending rollout or approvals. Monitor delivery when the user requests it.
- Lead reports with the result and evidence. Identify unverified paths, dirty worktrees, uncommitted changes, unpushed commits, and the next action when relevant.
- Describe current behavior and keep architecture, ownership, invariants, and relevant links easy to find. Put historical detail in Git, changelogs, or release notes.
- Give the user a short, copyable action only when it needs their authority, their information, or an interactive step. State the blocker and what you tried.

## Stack defaults

Use the existing stack when a project already has one. For new projects, consider Bun for services or Node for Next.js, Drizzle with PostgreSQL, Zod or Pydantic, Pino, and React with Tailwind and shadcn-style components. Consider Keycloak with Better Auth sessions for identity, and Helm and Argo CD with GitHub Actions and GHCR for delivery. Use Vitest, Playwright, or pytest as appropriate.
