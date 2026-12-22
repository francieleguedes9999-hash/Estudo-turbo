insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Terapeuta Ocupacional','FURB','Fundação Universidade Regional de Blumenau (FURB/SC)',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://concursos.furb.br/concurso/548 | Prova objetiva com gabarito oficial (consulta pública): https://anexos-r2.selecao.net.br/uploads/342/concursos/548/anexos/6b413dd9-f32c-4229-9ad0-08c0763bd694.zip','medio','Administrativa','Sul' from (values ('Português','Ortografia e fonologia','Leia o excerto:
Alguns pensadores têm sugerido que o Homo Sapiens,
essa variante que veio dar nessa humanidade que nós
constituímos agora, eliminou os outros possíveis Homos,
os outros parentes dele. Quer dizer, ele é um
exterminador [risos]. Ele é. E bem-sucedido. Aquela ideia
horrorosa do cinema de produzir um Exterminador do
Futuro é uma metáfora sobre o homem. O ser humano é
o exterminador do futuro em certo sentido.
No excerto, a palavra "bem-sucedido" foi escrita
corretamente. Analise as sentenças a seguir:
I.A humanidade tem agido como uma sem-noção, não
respeitando a pluralidade de existências que vivem na
Terra.
II.Há muita má-fé quando uma pequena parcela da
humanidade decide enriquecer às custas da destruição
do planeta.
III.Quando olhamos para a humanidade, nota-se muito
mal-grado em pensar a existência coletivamente,
cuidando de toda a diversidade que compõe a Terra.
Uma parcela luta, enquanto outra destrói sob o
argumento do progresso.
Está correta a grafia da palavra destacada em:','{"A": "I, apenas.", "B": "I, II e III.", "C": "III, apenas.", "D": "II e III, apenas.", "E": "I e II, apenas."}'::jsonb,'E','A alternativa E está correta: “I e II, apenas.”. Tema: Ortografia e fonologia (Português); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;