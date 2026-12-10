-- =====================================================================
-- ROTINA · banco de dados no Supabase (projeto próprio, separado do Pauta)
-- Cole tudo em: SQL Editor > New query > Run.
-- Pode rodar mais de uma vez: nada que já existe é apagado.
-- =====================================================================

-- Tudo o que o Rotina guarda: rotina, estudos, editais, idiomas, treinos, tarefas...
create table if not exists public.rotina_estado (
  user_id       uuid primary key default auth.uid() references auth.users on delete cascade,
  dados         jsonb not null default '{}'::jsonb,
  atualizado_em timestamptz not null default now()
);

-- Segurança: cada pessoa só vê e mexe no que é seu
alter table public.rotina_estado enable row level security;
drop policy if exists dono on public.rotina_estado;
create policy dono on public.rotina_estado for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
grant select, insert, update, delete on public.rotina_estado to authenticated;
