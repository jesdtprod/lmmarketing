# L&M Marketing POS

## L&M Supabase connection

The frontend uses `supabase-config.js` with project URL `https://kkyuwwsrkknywacbenfz.supabase.co`. Set `publishableKey` to this project's publishable or legacy anon key. Never use a secret or service-role key in the frontend. The L&M public key is configured; the copied source-project key has been removed.

All 40 migrations are applied in L&M and `manage-account` is deployed. Verified on 2026-12-21: all 27 business tables are empty, no auth users exist, RLS is enabled on every business table, and `needs_initial_admin()` returns true. Open the app to create the first L&M administrator.

## Legacy Apps Script setup

Phase 1 provides a single-branch POS foundation using a static frontend and a Google Apps Script Web App backed by Google Sheets.

## Deploy the API

1. Create a Google Sheet and open **Extensions > Apps Script**.
2. Paste `apps-script/Code.gs` into the project, set `SPREADSHEET_ID`, then run `setupSheets` once from the editor.
3. Deploy as a Web App with access set for the users who will use the POS. Copy the deployment URL.
4. Open the web app, use the settings button, and paste the URL. The browser stores it locally.

Apps Script does not handle browser CORS preflight requests. The frontend sends write payloads as `text/plain`; `doPost` then parses JSON manually.

## Sheets Created

- `Branches`: branch ID, branch name, branch type, address
- `Products`: product ID, product name, unit, default selling price, category, auto-generated SKU, low-stock level, status
- `Inventory`: branch ID, product ID, quantity
- `Sales`: sale ID, branch ID, sale date, customer ID, total, payment type, status
- `SaleItems`: sale ID, product ID, quantity, unit price

The initial branch is `MAIN`. Add products through the web app, record stock-in, and complete cash sales from the POS panel. The cashier can override the selling price for each cart item; the exact sale price is saved in `SaleItems`.
