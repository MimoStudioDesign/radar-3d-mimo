-- Execute uma vez no SQL Editor do projeto Supabase.
begin;
create table if not exists public.radar_members (user_id uuid primary key references auth.users(id) on delete cascade);
create table if not exists public.radar_state (id integer primary key check (id=1), data jsonb not null default '{"cfg":{},"items":[]}'::jsonb, revision bigint not null default 0);
alter table public.radar_members enable row level security;
alter table public.radar_state enable row level security;
revoke all on public.radar_members, public.radar_state from anon, authenticated;
grant select on public.radar_members to authenticated;
grant select on public.radar_state to authenticated;
grant update (data, revision) on public.radar_state to authenticated;
create policy radar_own_membership on public.radar_members for select to authenticated using (user_id = (select auth.uid()));
create policy radar_read on public.radar_state for select to authenticated using (exists (select 1 from public.radar_members where user_id=(select auth.uid())));
create policy radar_write on public.radar_state for update to authenticated using (exists (select 1 from public.radar_members where user_id=(select auth.uid()))) with check (exists (select 1 from public.radar_members where user_id=(select auth.uid())));
insert into public.radar_state(id) values(1) on conflict do nothing;
commit;
-- Depois de criar os dois usuários no painel Authentication > Users,
-- execute separadamente, substituindo os UUIDs pelos IDs reais:
-- insert into public.radar_members(user_id) values ('UUID-PABLO'), ('UUID-PATY');
