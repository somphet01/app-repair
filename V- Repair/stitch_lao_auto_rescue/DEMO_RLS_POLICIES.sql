-- Demo policies for the V-Repair prototype.
-- These policies are intentionally open for early testing with the public anon/publishable key.
-- Tighten them before launching a real production app.

alter table app_users enable row level security;
alter table customer_vehicles enable row level security;
alter table shops enable row level security;
alter table shop_services enable row level security;
alter table shop_hours enable row level security;
alter table rescue_requests enable row level security;
alter table rescue_request_events enable row level security;
alter table conversations enable row level security;
alter table messages enable row level security;
alter table shop_reviews enable row level security;

drop policy if exists "demo app users select" on app_users;
drop policy if exists "demo app users insert" on app_users;
drop policy if exists "demo rescue requests select" on rescue_requests;
drop policy if exists "demo rescue requests insert" on rescue_requests;
drop policy if exists "demo rescue requests update" on rescue_requests;

create policy "demo app users select"
on app_users
for select
to anon
using (true);

create policy "demo app users insert"
on app_users
for insert
to anon
with check (true);

create policy "demo rescue requests select"
on rescue_requests
for select
to anon
using (true);

create policy "demo rescue requests insert"
on rescue_requests
for insert
to anon
with check (true);

create policy "demo rescue requests update"
on rescue_requests
for update
to anon
using (true)
with check (true);
