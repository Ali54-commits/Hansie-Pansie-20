create table if not exists hp_content (
  section text primary key,
  data jsonb not null,
  updated_at timestamptz default now()
);
alter table hp_content enable row level security;
drop policy if exists "read all" on hp_content;
create policy "read all" on hp_content for select using (true);
drop policy if exists "insert all" on hp_content;
create policy "insert all" on hp_content for insert with check (true);
drop policy if exists "update all" on hp_content;
create policy "update all" on hp_content for update using (true) with check (true);
