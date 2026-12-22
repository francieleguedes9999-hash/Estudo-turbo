-- Texto-base das questões de interpretação (rodar no SQL Editor do Supabase)
alter table public.questoes_banco add column if not exists texto_base text;
-- Os textos oficiais coletados entram com update por id, ex.:
-- update public.questoes_banco set texto_base = '...' where id = 5649;
-- Questão dependente de texto e ainda sem texto_base continua no banco,
-- só não é exibida no app até o texto ser coletado. Nada é apagado.
