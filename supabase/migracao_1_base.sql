
-- ===== Notificações da app de Visitas (push no telemóvel) =====
create table if not exists cj_lojas_gop(loja text primary key, gop_id text not null, region text not null);
alter table cj_lojas_gop enable row level security;
drop policy if exists lojas_gop_ler on cj_lojas_gop;
create policy lojas_gop_ler on cj_lojas_gop for select to anon, authenticated using (true);
insert into cj_lojas_gop(loja,gop_id,region) values
('alverca','joao_martinho','sul'),
('malveira','joao_martinho','sul'),
('belas','joao_martinho','sul'),
('montelavar','joao_martinho','sul'),
('cacem','joao_martinho','sul'),
('sintra','joao_martinho','sul'),
('tapada_merces','joao_martinho','sul'),
('mem_martins','joao_martinho','sul'),
('mafra_mh','joao_martinho','sul'),
('mafra_mch','joao_martinho','sul'),
('bombarral','cristina_gomes','sul'),
('peniche','cristina_gomes','sul'),
('caldas','cristina_gomes','sul'),
('ponte_sor','cristina_gomes','sul'),
('almeirim','cristina_gomes','sul'),
('torres_novas','cristina_gomes','sul'),
('santarem','cristina_gomes','sul'),
('rio_maior','cristina_gomes','sul'),
('torres_novas_mch','cristina_gomes','sul'),
('torres_vedras','cristina_gomes','sul'),
('sesimbra','carina_paixao','sul'),
('barreiro_mch','carina_paixao','sul'),
('setubal','carina_paixao','sul'),
('moita','carina_paixao','sul'),
('palmela','carina_paixao','sul'),
('alhos_vedros','carina_paixao','sul'),
('quinta_conde','carina_paixao','sul'),
('pinhal_novo','carina_paixao','sul'),
('mdl_seixal','carina_paixao','sul'),
('beja_retail_mh','tiago_campos','sul'),
('evora','tiago_campos','sul'),
('beja_mch','tiago_campos','sul'),
('estremoz','tiago_campos','sul'),
('reguengos','tiago_campos','sul'),
('grandola','tiago_campos','sul'),
('carregado','tiago_campos','sul'),
('porto_alto_i','tiago_campos','sul'),
('s_magos','tiago_campos','sul'),
('vf_xira','tiago_campos','sul'),
('s_joao_talha','tiago_campos','sul'),
('loule_mh','catia_peleve','sul'),
('silves','catia_peleve','sul'),
('lagos','catia_peleve','sul'),
('quarteira','catia_peleve','sul'),
('vrs_antonio','catia_peleve','sul'),
('olhao','catia_peleve','sul'),
('faro','catia_peleve','sul'),
('odiaxere','catia_peleve','sul'),
('loule_mch','catia_peleve','sul'),
('portimao_ii','catia_peleve','sul'),
('sines','catia_peleve','sul'),
('alto_lumiar','liliana','sul'),
('alta_lisboa','liliana','sul'),
('arroja','liliana','sul'),
('colombo','liliana','sul'),
('estoril','liliana','sul'),
('marechal_g_cos','liliana','sul'),
('loures','liliana','sul'),
('tires','liliana','sul'),
('carcavelos','liliana','sul'),
('defens_chaves','liliana','sul'),
('lamego','marisa_rodrigues','norte'),
('chaves','marisa_rodrigues','norte'),
('braganca','marisa_rodrigues','norte'),
('amarante','marisa_rodrigues','norte'),
('mirandela','marisa_rodrigues','norte'),
('ponte_lima','marisa_rodrigues','norte'),
('moncao','marisa_rodrigues','norte'),
('vizela','marisa_rodrigues','norte'),
('viana_castelo','marisa_rodrigues','norte'),
('marco_canav_ii','marisa_rodrigues','norte'),
('fafe','marisa_rodrigues','norte'),
('esposende','sandra_ferreira','norte'),
('norte_shopping','sandra_ferreira','norte'),
('leca_balio','sandra_ferreira','norte'),
('maia_mira_mh','sandra_ferreira','norte'),
('maia_jard_mch','sandra_ferreira','norte'),
('trofa','sandra_ferreira','norte'),
('camara_lobos','sandra_ferreira','norte'),
('machico','sandra_ferreira','norte'),
('famalicao_r','sandra_ferreira','norte'),
('braga','sandra_ferreira','norte'),
('barcelos','sandra_ferreira','norte'),
('rio_tinto','andre_gomes','norte'),
('ermesinde','andre_gomes','norte'),
('maia_a_sant_mh','andre_gomes','norte'),
('valongo','andre_gomes','norte'),
('areosa','andre_gomes','norte'),
('vila_conde','andre_gomes','norte'),
('povoa_varzim','andre_gomes','norte'),
('santo_tirso','andre_gomes','norte'),
('paredes','andre_gomes','norte'),
('penafiel','andre_gomes','norte'),
('gaia','valter_norte','norte'),
('avintes','valter_norte','norte'),
('s_m_feira','valter_norte','norte'),
('oliveira_azeme','valter_norte','norte'),
('s_joao_madeira','valter_norte','norte'),
('fanzeres','valter_norte','norte'),
('valbom','valter_norte','norte'),
('s_felix_marinh','valter_norte','norte'),
('gulpilhares','valter_norte','norte'),
('vale_cambra','valter_norte','norte'),
('ovar_mch','valter_norte','norte'),
('figueira_foz','maria_joao','norte'),
('cantanhede','maria_joao','norte'),
('guarda','maria_joao','norte'),
('mangualde','maria_joao','norte'),
('coimbra','maria_joao','norte'),
('forum_coimbra','maria_joao','norte'),
('pombal','maria_joao','norte'),
('agueda','maria_joao','norte'),
('anadia','maria_joao','norte'),
('ilhavo','maria_joao','norte'),
('tomar','catia_almeida','norte'),
('ourem','catia_almeida','norte'),
('nazare','catia_almeida','norte'),
('abrantes','catia_almeida','norte'),
('leiria','catia_almeida','norte'),
('marinha_grande','catia_almeida','norte'),
('porto_de_mos','catia_almeida','norte'),
('fundao','catia_almeida','norte'),
('lousa','catia_almeida','norte'),
('castelo_branco','catia_almeida','norte')
on conflict (loja) do update set gop_id=excluded.gop_id, region=excluded.region;

create table if not exists cj_notif_categorias(categoria text primary key, titulo text not null, descricao text, perfis text[] not null, ordem int default 0, ativo boolean default true);
alter table cj_notif_categorias enable row level security;
drop policy if exists notif_cat_ler on cj_notif_categorias;
create policy notif_cat_ler on cj_notif_categorias for select to anon, authenticated using (true);
insert into cj_notif_categorias(categoria,titulo,descricao,perfis,ordem) values
 ('nc_gop','NC para o GOP','Nova NC aberta para uma loja da tua área','{gop,admin}',1),
 ('prazo','Prazos a expirar','Resumo diário de NC a vencer ou em atraso','{gop,crop,admin}',2),
 ('calendario','Calendário','Tarefas do calendário para hoje e amanhã','{gop,admin}',3),
 ('nc_crop','NC para a CROP','NC abertas ou resolvidas pelos GOPs na tua região','{crop,admin}',4),
 ('visita_inicio','Início de visita','Um GOP começou uma visita a uma loja','{crop,admin}',5),
 ('visita_fim','Fim de visita','Um GOP terminou uma visita','{crop,admin}',6),
 ('equip_avaria','Equipamento avariado','Nova avaria registada','{crop,admin}',7),
 ('equip_orcamento','Equipamento com orçamento','Avaria com orçamento ou decisão da CROP','{gop,crop,admin}',8),
 ('sistema','Alertas do sistema','Acessos bloqueados, erros e espaço','{admin}',9)
on conflict (categoria) do update set titulo=excluded.titulo, descricao=excluded.descricao, perfis=excluded.perfis, ordem=excluded.ordem;

create table if not exists cj_visitas_push(
  id bigserial primary key, endpoint text unique not null, p256dh text not null, auth text not null,
  quem text not null, perfil text, region text, prefs jsonb not null default '{}'::jsonb,
  criado_em timestamptz default now(), atualizado_em timestamptz default now());
alter table cj_visitas_push enable row level security;

create table if not exists cj_notif_fila(
  id bigserial primary key, categoria text not null, titulo text not null, corpo text, url text,
  quem text[] not null, dedupe_key text unique, criada_em timestamptz default now(),
  enviada_em timestamptz, tentativas int default 0, resultado text);
alter table cj_notif_fila enable row level security;
create index if not exists cj_notif_fila_pend on cj_notif_fila(id) where enviada_em is null;

create table if not exists cj_notif_config(chave text primary key, valor text not null);
alter table cj_notif_config enable row level security;
-- (as chaves VAPID e o segredo são inseridos à parte, ver notif_config.sql, não vão para o repositório)
insert into cj_notif_config(chave,valor) values ('admins','joao_martinho,cristina_gomes') on conflict (chave) do nothing;

-- ===== ajudantes =====
create or replace function cj_nome_loja(p text) returns text language sql immutable as $$ select initcap(replace(coalesce(p,''),'_',' ')) $$;
create or replace function cj_hoje() returns date language sql stable as $$ select (now() at time zone 'Europe/Lisbon')::date $$;
create or replace function cj_dest_admin() returns text[] language sql stable security definer set search_path=public as $$
  select string_to_array((select valor from cj_notif_config where chave='admins'),',') $$;
create or replace function cj_dest_gop(p_loja text) returns text[] language sql stable security definer set search_path=public as $$
  select coalesce((select array[gop_id] from cj_lojas_gop where loja=p_loja), array[]::text[]) $$;
create or replace function cj_region_loja(p_loja text) returns text language sql stable security definer set search_path=public as $$
  select coalesce((select region from cj_lojas_gop where loja=p_loja),'sul') $$;
create or replace function cj_dest_crop(p_region text) returns text[] language sql immutable as $$
  select case when p_region='norte' then array['crop_norte'] else array['crop'] end $$;

create or replace function cj_notif_enfileirar(p_cat text, p_titulo text, p_corpo text, p_quem text[], p_dedupe text default null, p_url text default './CoreJoint_Visitas.html')
returns void language plpgsql security definer set search_path=public as $$
begin
  if p_quem is null or array_length(p_quem,1) is null then return; end if;
  if not coalesce((select ativo from cj_notif_categorias where categoria=p_cat), true) then return; end if;
  insert into cj_notif_fila(categoria,titulo,corpo,url,quem,dedupe_key) values (p_cat,p_titulo,left(p_corpo,220),p_url,p_quem,p_dedupe)
  on conflict (dedupe_key) do nothing;
end $$;
revoke all on function cj_notif_enfileirar(text,text,text,text[],text,text) from public, anon, authenticated;

-- ===== NC (cj_tarefas): qualquer código novo funciona =====
create or replace function cj_trg_tarefa_nova() returns trigger language plpgsql security definer set search_path=public as $$
declare v_reg text; v_txt text; v_por_crop boolean;
begin
  if coalesce(new.estado,'pendente')<>'pendente' then return new; end if;
  v_reg:=cj_region_loja(new.loja);
  v_por_crop:= coalesce(new.criado_por,'') ilike 'crop%' or coalesce(new.codigo,'') ilike 'crop%';
  v_txt:=coalesce(new.descricao,new.codigo,'NC')||case when coalesce(new.prazo,'') ~ '^\d{4}-\d{2}-\d{2}$' then ' · prazo '||to_char(case when new.prazo ~ '^\d{4}-\d{2}-\d{2}$' then new.prazo::date end,'DD/MM') else '' end;
  if v_por_crop then
    perform cj_notif_enfileirar('nc_gop','Nova NC · '||cj_nome_loja(new.loja), v_txt, cj_dest_gop(new.loja), 'nc:'||new.id);
  else
    perform cj_notif_enfileirar('nc_crop','NC aberta · '||cj_nome_loja(new.loja), coalesce(new.criado_por,'GOP')||': '||v_txt, cj_dest_crop(v_reg), 'nc:'||new.id);
  end if;
  return new;
exception when others then return new; end $$;
drop trigger if exists trg_tarefa_nova on cj_tarefas;
create trigger trg_tarefa_nova after insert on cj_tarefas for each row execute function cj_trg_tarefa_nova();

create or replace function cj_trg_tarefa_concluida() returns trigger language plpgsql security definer set search_path=public as $$
begin
  if new.estado='concluida' and coalesce(old.estado,'')<>'concluida' then
    perform cj_notif_enfileirar('nc_crop','NC resolvida · '||cj_nome_loja(new.loja), coalesce(new.concluido_por,'GOP')||': '||coalesce(new.descricao,new.codigo,'NC'), cj_dest_crop(cj_region_loja(new.loja)), 'ncok:'||new.id);
  end if;
  return new;
exception when others then return new; end $$;
drop trigger if exists trg_tarefa_concluida on cj_tarefas;
create trigger trg_tarefa_concluida after update on cj_tarefas for each row execute function cj_trg_tarefa_concluida();

-- ===== Equipamentos =====
create or replace function cj_trg_avaria_nova() returns trigger language plpgsql security definer set search_path=public as $$
begin
  perform cj_notif_enfileirar('equip_avaria','Equipamento avariado · '||cj_nome_loja(new.loja), coalesce(new.equip_label,new.equip_id)||coalesce(' · '||nullif(new.notas_gop,''),'')||' ('||coalesce(new.gop_nome,'GOP')||')', cj_dest_crop(coalesce(nullif(new.region,''),cj_region_loja(new.loja))), 'av:'||new.id);
  return new;
exception when others then return new; end $$;
drop trigger if exists trg_avaria_nova on cj_equipamentos_avarias;
create trigger trg_avaria_nova after insert on cj_equipamentos_avarias for each row execute function cj_trg_avaria_nova();

create or replace function cj_trg_avaria_upd() returns trigger language plpgsql security definer set search_path=public as $$
declare v_reg text;
begin
  v_reg:=coalesce(nullif(new.region,''),cj_region_loja(new.loja));
  if coalesce(new.orcamento,'')<>'' and coalesce(old.orcamento,'')='' then
    perform cj_notif_enfileirar('equip_orcamento','Orçamento registado · '||cj_nome_loja(new.loja), coalesce(new.equip_label,new.equip_id)||' · orçamento '||left(new.orcamento,60), cj_dest_crop(v_reg), 'avorc:'||new.id);
  end if;
  if coalesce(new.validacao,'')<>'' and coalesce(old.validacao,'')<>coalesce(new.validacao,'') then
    perform cj_notif_enfileirar('equip_orcamento','CROP respondeu · '||cj_nome_loja(new.loja), coalesce(new.equip_label,new.equip_id)||' · '||new.validacao||coalesce(' · '||nullif(new.notas_crop,''),''), array[new.gop_id], 'avval:'||new.id||':'||md5(new.validacao));
  end if;
  return new;
exception when others then return new; end $$;
drop trigger if exists trg_avaria_upd on cj_equipamentos_avarias;
create trigger trg_avaria_upd after update on cj_equipamentos_avarias for each row execute function cj_trg_avaria_upd();

-- ===== Visitas =====
create or replace function cj_trg_visita_fim() returns trigger language plpgsql security definer set search_path=public as $$
begin
  perform cj_notif_enfileirar('visita_fim','Visita terminada · '||cj_nome_loja(new.loja), coalesce(new.saved_by,'GOP')||' terminou a visita', cj_dest_crop(cj_region_loja(new.loja))||cj_dest_admin(), 'vfim:'||new.id);
  return new;
exception when others then return new; end $$;
drop trigger if exists trg_visita_fim on cj_visitas;
create trigger trg_visita_fim after insert on cj_visitas for each row execute function cj_trg_visita_fim();

create or replace function cj_notif_visita_inicio(p_loja text, p_quem text, p_tipo text default 'normal') returns void language plpgsql security definer set search_path=public as $$
begin
  perform cj_notif_enfileirar('visita_inicio','Visita iniciada · '||cj_nome_loja(p_loja), coalesce(p_quem,'GOP')||' começou uma visita '||coalesce(p_tipo,''), cj_dest_crop(cj_region_loja(p_loja))||cj_dest_admin(), 'vini:'||p_loja||':'||coalesce(p_quem,'')||':'||to_char(now() at time zone 'Europe/Lisbon','YYYYMMDDHH24'));
end $$;
grant execute on function cj_notif_visita_inicio(text,text,text) to anon, authenticated;

-- ===== Sistema =====
create or replace function cj_trg_bloqueio() returns trigger language plpgsql security definer set search_path=public as $$
begin
  perform cj_notif_enfileirar('sistema','Acesso bloqueado', coalesce(new.perfil,'?')||' · '||coalesce(new.origem,''), cj_dest_admin(), 'blq:'||new.id);
  return new;
exception when others then return new; end $$;
drop trigger if exists trg_bloqueio on cj_acessos_bloqueados;
create trigger trg_bloqueio after insert on cj_acessos_bloqueados for each row execute function cj_trg_bloqueio();

-- ===== Subscrições (chamadas pela app) =====
create or replace function cj_push_registar(p_endpoint text, p_p256dh text, p_auth text, p_quem text, p_perfil text, p_region text, p_prefs jsonb default null)
returns void language plpgsql security definer set search_path=public as $$
begin
  insert into cj_visitas_push(endpoint,p256dh,auth,quem,perfil,region,prefs) values (p_endpoint,p_p256dh,p_auth,p_quem,p_perfil,p_region,coalesce(p_prefs,'{}'::jsonb))
  on conflict (endpoint) do update set p256dh=excluded.p256dh, auth=excluded.auth, quem=excluded.quem, perfil=excluded.perfil, region=excluded.region,
    prefs=case when p_prefs is null then cj_visitas_push.prefs else p_prefs end, atualizado_em=now();
end $$;
create or replace function cj_push_remover(p_endpoint text) returns void language sql security definer set search_path=public as $$ delete from cj_visitas_push where endpoint=p_endpoint $$;
create or replace function cj_push_prefs_ler(p_endpoint text) returns jsonb language sql security definer set search_path=public as $$ select prefs from cj_visitas_push where endpoint=p_endpoint $$;
create or replace function cj_notif_teste(p_endpoint text) returns void language plpgsql security definer set search_path=public as $$
declare v_quem text;
begin
  select quem into v_quem from cj_visitas_push where endpoint=p_endpoint;
  if v_quem is null then return; end if;
  insert into cj_notif_fila(categoria,titulo,corpo,url,quem,dedupe_key) values ('teste','Notificações ativas','Está tudo a funcionar neste telemóvel.','./CoreJoint_Visitas.html',array[v_quem],'teste:'||p_endpoint||':'||extract(epoch from now())::bigint);
end $$;
grant execute on function cj_push_registar(text,text,text,text,text,text,jsonb), cj_push_remover(text), cj_push_prefs_ler(text), cj_notif_teste(text) to anon, authenticated;
