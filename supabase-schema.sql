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

-- Laudos PDF ficam em bucket privado e são cifrados no navegador antes do envio.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('atlas-exams', 'atlas-exams', false, 20972544, array['application/octet-stream'])
on conflict (id) do update set
  public = false,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists atlas_exam_pdf_insert_own on storage.objects;
create policy atlas_exam_pdf_insert_own
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'atlas-exams'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

drop policy if exists atlas_exam_pdf_select_own on storage.objects;
create policy atlas_exam_pdf_select_own
  on storage.objects for select to authenticated
  using (
    bucket_id = 'atlas-exams'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

drop policy if exists atlas_exam_pdf_delete_own on storage.objects;
create policy atlas_exam_pdf_delete_own
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'atlas-exams'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );
