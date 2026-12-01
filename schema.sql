-- Tabella per la sincronizzazione di Lingua SRS.
-- Ogni utente vede e modifica solo la propria riga.

create table if not exists public.user_data_lingua (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  payload    jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_data_lingua enable row level security;

drop policy if exists "lettura propri dati" on public.user_data_lingua;
create policy "lettura propri dati"
  on public.user_data_lingua for select
  using (auth.uid() = user_id);

drop policy if exists "inserimento propri dati" on public.user_data_lingua;
create policy "inserimento propri dati"
  on public.user_data_lingua for insert
  with check (auth.uid() = user_id);

drop policy if exists "aggiornamento propri dati" on public.user_data_lingua;
create policy "aggiornamento propri dati"
  on public.user_data_lingua for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
