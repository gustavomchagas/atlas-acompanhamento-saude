-- Rode este arquivo no SQL Editor do projeto Supabase.
-- Os registros são armazenados como texto cifrado pelo navegador antes do envio.

create table if not exists public.atlas_vault (
  user_id uuid primary key references auth.users (id) on delete cascade,
  payload text not null,
  salt text not null,
  iv text not null,
  updated_at timestamptz not null default now()
);

alter table public.atlas_vault enable row level security;
revoke all on table public.atlas_vault from anon, authenticated;
grant select, insert, update, delete on table public.atlas_vault to authenticated;

drop policy if exists atlas_vault_select_own on public.atlas_vault;
create policy atlas_vault_select_own
  on public.atlas_vault for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists atlas_vault_insert_own on public.atlas_vault;
create policy atlas_vault_insert_own
  on public.atlas_vault for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists atlas_vault_update_own on public.atlas_vault;
create policy atlas_vault_update_own
  on public.atlas_vault for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists atlas_vault_delete_own on public.atlas_vault;
create policy atlas_vault_delete_own
  on public.atlas_vault for delete to authenticated
  using ((select auth.uid()) = user_id);
