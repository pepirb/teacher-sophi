-- Teacher Sophi: tablas para un proyecto nuevo de Supabase.
-- Pegar todo en Supabase > SQL Editor > Run.

create table if not exists clients (
  id text primary key,
  name text not null,
  created_at timestamptz not null default now()
);

create table if not exists entries (
  id bigint primary key,
  client_id text not null,
  date text not null,
  start_time text not null,
  end_time text not null,
  duration numeric not null,
  rate numeric not null,
  guest_count integer not null default 0,
  guest_names text not null default '',
  amount numeric not null
);

create table if not exists history (
  id bigint primary key,
  date_closed text not null,
  closed_timestamp bigint not null,
  client_names text not null,
  total_amount numeric not null,
  entries jsonb not null default '[]'
);

-- La app no tiene login: usa la clave pública, así que se le da acceso completo.
alter table clients enable row level security;
alter table entries enable row level security;
alter table history enable row level security;
create policy "app clients" on clients for all to anon using (true) with check (true);
create policy "app entries" on entries for all to anon using (true) with check (true);
create policy "app history" on history for all to anon using (true) with check (true);
grant select, insert, update, delete on clients, entries, history to anon;
