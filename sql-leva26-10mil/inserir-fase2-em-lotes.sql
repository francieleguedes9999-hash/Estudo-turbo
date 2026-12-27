-- Leva26-10mil FASE 2 em lotes (alternativa se a transacao unica der timeout).
-- Pre-requisito: FASE 1 de inserir-via-pg-net.sql rodada e conferencia
-- respostas=1241 erros=0. Rodar UM bloco por vez, em ordem, conferindo
-- o total apos cada lote. Idempotente (on conflict md5 do nothing):
-- repetir um lote nao duplica. Esperado final: 150321 -> ate 160321.
-- Trocar :ini/:fim pelos valores de cada lote: 1-200,201-400,401-600,
-- 601-800,801-1000,1001-1241.
do $$
declare fila record; resp record; antes bigint; depois bigint;
  ini int := 1; fim int := 200;
begin
  select count(*) into antes from public.questoes_banco;
  for fila in select * from public._pg_net_fila_leva26
              where parte between ini and fim order by parte loop
    select r.* into resp from net._http_response r where r.id = fila.requisicao_id;
    if not found then raise exception 'Parte % sem resposta', fila.parte; end if;
    if resp.status_code <> 200 then raise exception 'Parte % HTTP %', fila.parte, resp.status_code; end if;
    if resp.content not like 'insert into public.questoes_banco%'
       or resp.content not like '%on conflict (md5(enunciado)) do nothing%'
    then raise exception 'Parte % conteudo inesperado', fila.parte; end if;
    execute resp.content;
  end loop;
  select count(*) into depois from public.questoes_banco;
  raise notice 'Lote %-% antes % depois % novas %', ini, fim, antes, depois, depois-antes;
end $$;
select count(*) as total_banco from public.questoes_banco;
-- Apos o ultimo lote: delete from public._pg_net_fila_leva26;
