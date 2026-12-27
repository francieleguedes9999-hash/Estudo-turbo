-- Estudo Turbo: leva26-10mil (10000 questoes reais oficiais 2024-2026).
-- Rodar no SQL Editor do Supabase do app, como organizadora, SOMENTE
-- depois de publicar sql-leva26-10mil/ no GitHub (branch main) e com o
-- sim explicito da Franciele. Idempotente: cada parte usa
-- on conflict (md5(enunciado)) do nothing.
-- DUAS execucoes separadas: FASE 1, esperar as respostas chegarem
-- (conferir com a consulta de conferencia), depois FASE 2.
-- Os ids das requisicoes ficam guardados na tabela de fila criada na
-- FASE 1; a FASE 2 le cada resposta por esse id guardado (a linha da
-- fila interna do pg_net e apagada apos o processamento, por isso nao
-- se faz juncao com ela).

-- ================= FASE 1 =================
create table if not exists public._pg_net_fila_leva26 (
  parte int primary key,
  requisicao_id bigint not null,
  url text not null,
  criado_em timestamptz not null default now()
);
alter table public._pg_net_fila_leva26 enable row level security;
delete from public._pg_net_fila_leva26;

insert into public._pg_net_fila_leva26 (parte, requisicao_id, url)
select i,
       net.http_get(
         url := 'https://raw.githubusercontent.com/francieleguedes9999-hash/Estudo-turbo/main/sql-leva26-10mil/parte-'
                || lpad(i::text, 4, '0') || '.sql',
         timeout_milliseconds := 30000),
       'https://raw.githubusercontent.com/francieleguedes9999-hash/Estudo-turbo/main/sql-leva26-10mil/parte-'
       || lpad(i::text, 4, '0') || '.sql'
from generate_series(1, 1241) as i;

select count(*) as partes_enfileiradas from public._pg_net_fila_leva26;

-- Conferencia (rodar ate respostas = 1241 e erros = 0 antes da FASE 2):
-- select count(*) as respostas,
--        count(*) filter (where r.status_code <> 200) as erros
-- from public._pg_net_fila_leva26 f
-- join net._http_response r on r.id = f.requisicao_id;

-- ================= FASE 2 =================
-- Descomentar tudo abaixo e rodar em execucao separada, so com todas
-- as 1241 respostas HTTP 200 conferidas. Se alguma parte ainda nao tiver
-- resposta, a transacao inteira e desfeita e nada entra pela metade:
-- basta esperar e rodar a FASE 2 de novo.
-- do $$
-- declare
--   fila record;
--   resp record;
--   total_antes bigint;
--   total_depois bigint;
-- begin
--   if (select count(*) from public._pg_net_fila_leva26) <> 1241 then
--     raise exception 'Fila incompleta: rode a FASE 1 de novo';
--   end if;
--   select count(*) into total_antes from public.questoes_banco;
--   for fila in
--     select * from public._pg_net_fila_leva26 order by parte
--   loop
--     select r.* into resp
--     from net._http_response r
--     where r.id = fila.requisicao_id;
--     if not found then
--       raise exception 'Parte % ainda sem resposta (requisicao %): espere e rode a FASE 2 de novo',
--         fila.parte, fila.requisicao_id;
--     end if;
--     if resp.status_code <> 200 then
--       raise exception 'Parte % retornou HTTP %', fila.parte, resp.status_code;
--     end if;
--     if resp.content not like 'insert into public.questoes_banco%'
--        or resp.content not like '%on conflict (md5(enunciado)) do nothing%' then
--       raise exception 'Parte % com conteudo inesperado', fila.parte;
--     end if;
--     execute resp.content;
--   end loop;
--   select count(*) into total_depois from public.questoes_banco;
--   raise notice 'Antes % depois % novas %',
--     total_antes, total_depois, total_depois - total_antes;
--   delete from public._pg_net_fila_leva26;
-- end $$;
-- select count(*) as total_banco from public.questoes_banco;
