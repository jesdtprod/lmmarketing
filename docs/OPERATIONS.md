# Production Operations

## Backup And Restore

1. In Supabase, create a database backup before every production release and retain a dated export of the critical tables.
2. Record the backup date, release commit, and operator in the release log.
3. Test restoration in a separate Supabase project before relying on a backup for an incident.
4. Never restore into production until the restored inventory, sales totals, and credit balances have been checked.

## Account Recovery

1. Maintain at least two active administrator accounts with separately stored credentials.
2. Use the administrator account screen to deactivate access instead of deleting historical accounts.
3. Staff branch assignment is permanent after account creation. Create a replacement account if a staff member permanently moves branches.
4. Resetting a staff or another administrator password requires that person to choose a new password at the next sign-in.

## Release Procedure

1. Run `node --check app.js` and `node scripts/check-pos.mjs`.
2. Apply all pending SQL files in `supabase/migrations/` to Supabase in filename order.
3. Deploy `supabase/functions/manage-account/index.ts` as the `manage-account` Edge Function with legacy JWT verification disabled.
4. Push the tested commit to `main`, then verify the GitHub Pages application in a fresh browser session.
5. Test administrator login, staff login, one stock-in, one cash sale, one credit payment, and one transfer before announcing the release.

## Migration Automation

When Supabase CLI access is configured for the project, replace manual SQL Editor deployment with:

```powershell
supabase db push --remote=kkyuwwsrkknywacbenfz --dry-run
supabase db push --remote=kkyuwwsrkknywacbenfz
supabase functions deploy manage-account --remote=kkyuwwsrkknywacbenfz --no-verify-jwt
```

Keep the access token outside the repository, such as in a secure local environment variable or CI secret.

## Fresh L&M Marketing Setup

Target only project `kkyuwwsrkknywacbenfz`. Apply the existing migration files to an empty project; do not restore a source-business backup or import its users or operational records. Do not run `clear_operational_data()` as part of installation.

1. Sign the CLI into a Supabase account that can access the L&M project (`npx supabase login`).
2. Confirm that the target has no existing business tables or records before applying migrations.
3. Run the dry run and deployment commands above. If this network cannot reach the direct IPv6 database endpoint, use the project's **Connect > Session pooler** connection details through a secure local environment; keep passwords outside repository files and command history.
4. Deploy `manage-account`, and add the L&M public publishable or anon key to `supabase-config.js`.
5. Verify the tables, functions and RLS policies exist; confirm there are no business records or profiles, and that `needs_initial_admin()` returns true.
6. Open the app to create a new L&M administrator and main branch. Verify sign-in, branch creation and an empty inventory before beginning business use.

Verified 2026-12-21: CLI access works for L&M; all 40 migration versions match the remote database. All 27 public business tables and auth users are empty; every public business table has RLS enabled. `manage-account` is deployed, the anonymous setup RPC returns true, and the account endpoint rejects unauthenticated requests with HTTP 401. The L&M public key is configured in the frontend. Browser verification remains unavailable.
