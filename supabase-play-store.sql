-- Volei6 · ajustes para a Google Play (19/12/2026)
-- Aplicado em 20/12/2026 no projeto Supabase do Volei6 (migração v6_play_store_denuncias_e_excluir_conta).
-- 1) denúncias do mural  2) mural esconde o que tiver 3 denúncias  3) excluir minha conta

create table if not exists public.v6_denuncias(
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.v6_mural(id) on delete cascade,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  motivo text not null default '',
  criado timestamptz not null default now(),
  unique(post_id,user_id));
alter table public.v6_denuncias enable row level security;
drop policy if exists v6_den_ins on public.v6_denuncias;
create policy v6_den_ins on public.v6_denuncias for insert to authenticated with check (user_id=auth.uid());
drop policy if exists v6_den_sel on public.v6_denuncias;
create policy v6_den_sel on public.v6_denuncias for select to authenticated using (user_id=auth.uid());

create or replace function public.v6_denuncias_de(p uuid) returns int
language sql stable security definer set search_path=public
as $$ select count(*)::int from v6_denuncias where post_id=p $$;

drop policy if exists v6_mur_sel on public.v6_mural;
create policy v6_mur_sel on public.v6_mural for select
  using (user_id=auth.uid() or public.v6_denuncias_de(id)<3);

create or replace function public.v6_apagar_minha_conta() returns void
language plpgsql security definer set search_path=public
as $$
declare u uuid:=auth.uid();
begin
  if u is null then raise exception 'entre na sua conta'; end if;
  -- times em que a pessoa é a única administradora (ou única participante): apaga o time inteiro (cascata)
  delete from v6_times t
   where (exists(select 1 from v6_membros m where m.time_id=t.id and m.user_id=u and m.admin)
          and not exists(select 1 from v6_membros m where m.time_id=t.id and m.user_id<>u and m.admin))
      or (t.criado_por=u and not exists(select 1 from v6_membros m where m.time_id=t.id and m.user_id<>u));
  -- times que continuam: passa o "criado por" para outro membro (administrador primeiro)
  update v6_times t set criado_por=(select m.user_id from v6_membros m where m.time_id=t.id and m.user_id<>u order by m.admin desc, m.criado limit 1)
   where t.criado_por=u;
  delete from v6_denuncias where user_id=u;
  delete from v6_mural where user_id=u;
  delete from v6_palpites where user_id=u;
  delete from v6_autorizacoes where user_id=u;
  update v6_preparo set user_id=null where user_id=u;
  delete from v6_membros where user_id=u;
end $$;
revoke all on function public.v6_apagar_minha_conta() from public, anon;
grant execute on function public.v6_apagar_minha_conta() to authenticated;
