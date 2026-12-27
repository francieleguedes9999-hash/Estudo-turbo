-- Estudo Turbo: 44 questões extras História/Geografia Alagoas 2024-2026.
-- SQL Editor Supabase lhndwituyzxuvubsxhck, organizadora.
-- DUAS execuções: PASSO 1, esperar segundos, PASSO 2 (pg_net dispara após commit).
-- Idempotente: on conflict (md5(enunciado)) do nothing.

-- PASSO 1
select i as parte, net.http_get(
  url := 'https://raw.githubusercontent.com/francieleguedes9999-hash/Estudo-turbo/main/sql-alagoas-extra-2024-2026/parte-'
         || lpad(i::text, 4, '0') || '.sql',
  timeout_milliseconds := 30000) as requisicao
from generate_series(1,9) as i;

-- PASSO 2 (descomentar e rodar em execução separada)
-- do $$
-- declare i int; resp record; corpo text; total_antes bigint; total_depois bigint; url_parte text;
-- begin
--   select count(*) into total_antes from public.questoes_banco;
--   for i in 1..9 loop
--     url_parte := 'https://raw.githubusercontent.com/francieleguedes9999-hash/Estudo-turbo/main/sql-alagoas-extra-2024-2026/parte-' || lpad(i::text,4,'0') || '.sql';
--     select r.* into resp from net._http_response r join net.http_request_queue q on q.id=r.id
--       where q.url=url_parte order by r.id desc limit 1;
--     if not found or resp.status_code <> 200 then raise exception 'Parte % sem 200', i; end if;
--     corpo := resp.content;
--     if corpo not like 'insert into public.questoes_banco%' or corpo not like '%on conflict (md5(enunciado)) do nothing%'
--       then raise exception 'Parte % inesperada', i; end if;
--     execute corpo;
--   end loop;
--   select count(*) into total_depois from public.questoes_banco;
--   raise notice 'Antes % depois % novas %', total_antes, total_depois, total_depois-total_antes;
-- end $$;
-- select count(*) as total_banco from public.questoes_banco;
-- select materia, count(*) from public.questoes_banco where assunto ilike 'Alagoas:%' group by materia;
