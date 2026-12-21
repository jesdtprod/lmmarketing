-- New Supabase projects can omit automatic Data API grants.
-- Table privileges are required in addition to the existing RLS policies.
-- Keep anonymous access, RLS, and all row-level policies unchanged.
grant usage on schema public to authenticated, service_role;

grant select on table
  public.account_audit,
  public.branch_products,
  public.branches,
  public.credit_payments,
  public.customer_credit_accounts,
  public.customers,
  public.daily_expenses,
  public.daily_spot_cash,
  public.inventory,
  public.inventory_cost_batches,
  public.inventory_quarantine_cases,
  public.inventory_quarantine_items,
  public.inventory_return_lots,
  public.product_bundle_components,
  public.products,
  public.profiles,
  public.sale_bundle_component_allocations,
  public.sale_item_cost_allocations,
  public.sale_item_price_allocations,
  public.sale_items,
  public.sale_return_items,
  public.sale_return_replacement_allocations,
  public.sale_returns,
  public.sales,
  public.stock_ins,
  public.stock_transfers,
  public.transfer_batch_allocations
to authenticated;

-- Direct browser writes supported by the existing operation-specific policies.
grant insert, update, delete on table
  public.branches, public.branch_products, public.products
to authenticated;
grant insert, update on table public.customers to authenticated;

-- Account management and backups run server-side with the service role.
grant select, insert, update, delete on table
  public.account_audit,
  public.branch_products,
  public.branches,
  public.credit_payments,
  public.customer_credit_accounts,
  public.customers,
  public.daily_expenses,
  public.daily_spot_cash,
  public.inventory,
  public.inventory_cost_batches,
  public.inventory_quarantine_cases,
  public.inventory_quarantine_items,
  public.inventory_return_lots,
  public.product_bundle_components,
  public.products,
  public.profiles,
  public.sale_bundle_component_allocations,
  public.sale_item_cost_allocations,
  public.sale_item_price_allocations,
  public.sale_items,
  public.sale_return_items,
  public.sale_return_replacement_allocations,
  public.sale_returns,
  public.sales,
  public.stock_ins,
  public.stock_transfers,
  public.transfer_batch_allocations
to service_role;
