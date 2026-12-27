-- Estudo Turbo: insere 90 questões de História/Geografia de Alagoas (Cebraspe 2026).
-- Executar no SQL Editor do Supabase do app (projeto lhndwituyzxuvubsxhck),
-- logado como organizadora. Idempotente: cada parte usa
-- on conflict (md5(enunciado)) do nothing, então rodar de novo não duplica.
do $$
declare
  i int;
  req bigint;
  resp record;
  corpo text;
  tentativas int;
  total_antes bigint;
  total_depois bigint;
begin
  select count(*) into total_antes from public.questoes_banco;
  raise notice 'Total antes: %', total_antes;

  for i in 1..18 loop
    select net.http_get(
      url := 'https://raw.githubusercontent.com/francieleguedes9999-hash/Estudo-turbo/main/sql-alagoas-2026/parte-'
             || lpad(i::text, 4, '0') || '.sql',
      timeout_milliseconds := 30000
    ) into req;

    tentativas := 0;
    loop
      select * into resp from net._http_response where id = req;
      exit when found;
      tentativas := tentativas + 1;
      if tentativas > 120 then
        raise exception 'Timeout baixando parte %', i;
      end if;
      perform pg_sleep(0.5);
    end loop;

    if resp.status_code <> 200 then
      raise exception 'Parte % retornou HTTP %', i, resp.status_code;
    end if;

    corpo := resp.content;
    if corpo not like 'insert into public.questoes_banco%'
       or corpo not like '%on conflict (md5(enunciado)) do nothing%' then
      raise exception 'Parte % com conteúdo inesperado, nada executado dela', i;
    end if;

    execute corpo;
    raise notice 'Parte % executada', i;
  end loop;

  select count(*) into total_depois from public.questoes_banco;
  raise notice 'Total depois: % (entraram % novas)', total_depois, total_depois - total_antes;
end $$;

select count(*) as total_banco from public.questoes_banco;
select materia, count(*) as questoes_alagoas
from public.questoes_banco
where assunto ilike 'Alagoas:%'
group by materia
order by materia;
