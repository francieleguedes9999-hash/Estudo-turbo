-- Estudo Turbo: 44 questões extras História/Geografia Alagoas 2024-2026.
-- SQL Editor Supabase lhndwituyzxuvubsxhck, organizadora.
-- DUAS execuções: PASSO 1, esperar alguns segundos, PASSO 2.
-- Idempotente: on conflict (md5(enunciado)) do nothing.
--
-- Correção da fila do pg_net: os IDs das requisições são guardados no
-- PASSO 1. Não junte com net.http_request_queue no PASSO 2: a linha da
-- fila é apagada quando o worker processa a requisição, então a junção
-- não encontra a resposta. A resposta fica em net._http_response,
-- localizada pelo ID guardado.

-- PASSO 1
create table if not exists public._pg_net_fila_importacao (
  parte int primary key,
  requisicao_id bigint not null,
  url text not null,
  criado_em timestamptz not null default now()
);
alter table public._pg_net_fila_importacao enable row level security;
delete from public._pg_net_fila_importacao;

insert into public._pg_net_fila_importacao (parte, requisicao_id, url)
select i,
       net.http_get(
         url := 'https://raw.githubusercontent.com/francieleguedes9999-hash/Estudo-turbo/main/sql-alagoas-extra-2024-2026/parte-'
                || lpad(i::text, 4, '0') || '.sql',
         timeout_milliseconds := 30000),
       'https://raw.githubusercontent.com/francieleguedes9999-hash/Estudo-turbo/main/sql-alagoas-extra-2024-2026/parte-'
       || lpad(i::text, 4, '0') || '.sql'
from generate_series(1, 9) as i;

select parte, requisicao_id, url
from public._pg_net_fila_importacao
order by parte;

-- PASSO 2 (descomentar tudo abaixo e rodar em execução separada,
-- depois de esperar alguns segundos do PASSO 1)
-- do $$
-- declare
--   fila record;
--   resp record;
--   corpo text;
--   total_antes bigint;
--   total_depois bigint;
-- begin
--   if (select count(*) from public._pg_net_fila_importacao) <> 9 then
--     raise exception 'Fila incompleta: rode o PASSO 1 de novo';
--   end if;
--   select count(*) into total_antes from public.questoes_banco;
--   for fila in
--     select * from public._pg_net_fila_importacao order by parte
--   loop
--     select r.* into resp
--     from net._http_response r
--     where r.id = fila.requisicao_id;
--     if not found then
--       raise exception 'Parte % ainda sem resposta (requisição %): espere e rode o PASSO 2 de novo',
--         fila.parte, fila.requisicao_id;
--     end if;
--     if resp.status_code <> 200 then
--       raise exception 'Parte % retornou HTTP %', fila.parte, resp.status_code;
--     end if;
--     corpo := resp.content;
--     if corpo not like 'insert into public.questoes_banco%'
--        or corpo not like '%on conflict (md5(enunciado)) do nothing%' then
--       raise exception 'Parte % com conteúdo inesperado', fila.parte;
--     end if;
--     execute corpo;
--   end loop;
--   select count(*) into total_depois from public.questoes_banco;
--   raise notice 'Antes % depois % novas %',
--     total_antes, total_depois, total_depois - total_antes;
--   delete from public._pg_net_fila_importacao;
-- end $$;
-- select count(*) as total_banco from public.questoes_banco;
-- select materia, count(*) as questoes_alagoas
-- from public.questoes_banco
-- where assunto ilike 'Alagoas:%'
-- group by materia
-- order by materia;
