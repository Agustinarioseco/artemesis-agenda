-- Artemesis Agenda: tabla para guardar los datos de cada usuario
create table public.agenda_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

-- Seguridad: cada usuario solo puede ver y modificar su propia fila
alter table public.agenda_data enable row level security;

create policy "agenda_select_propia" on public.agenda_data
  for select to authenticated using (auth.uid() = user_id);

create policy "agenda_insert_propia" on public.agenda_data
  for insert to authenticated with check (auth.uid() = user_id);

create policy "agenda_update_propia" on public.agenda_data
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
