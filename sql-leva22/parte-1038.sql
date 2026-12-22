insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Geografo','FURB','FAMGOV de Governador Celso Ramos/SC',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://concursos.furb.br/concurso/509 | Prova objetiva com gabarito oficial (consulta pública): https://anexos-r2.selecao.net.br/uploads/342/concursos/509/anexos/1e737038-527f-4ade-b5b8-d45aa3f322b4.zip','superior','Engenharia','Sul' from (values ('Português','Interpretação de texto','A partir da leitura atenta do texto, analise as sentenças a
seguir:
I.O texto permite ao leitor compreender que, ao pensar
na Copa do Mundo de Futebol que acontecerá este ano,
na América do Norte, é necessário olhar criticamente
para a questão climática, uma vez que, nos últimos 40
anos, a humanidade não freou a emissão de gases do
efeito estufa na atmosfera, logo, a temperatura média do
planeta não estagnou, nem reduziu, o que poderá
contribuir para temperaturas elevadas durante os jogos
em 2026.
II.Um estudo concluiu que, apesar de a minoria dos
estádios que sediarão os jogos correrem risco muito
elevado de apresentar condições de estresse térmico
extremo, essa é uma questão que requer atenção,
cuidado e medidas antecipadas.
III.O período de maior possibilidade de estresse térmico
extremo é à tarde. Considerando as variáveis calor,
umidade, radiação solar e esforço físico, nesse período,
os atletas podem sofrer uma queda elevada de água no
organismo.
GEÓGRAFO - 1 2
É correto o que se afirma em:','{"A": "I e III, apenas.", "B": "II e III, apenas.", "C": "II, apenas.", "D": "I, apenas.", "E": "I, II e III."}'::jsonb,'A','A alternativa A está correta: “I e III, apenas.”. Tema: Interpretação de texto (Português); as demais alternativas não correspondem ao comando do enunciado.'),('Português','Concordância verbal e nominal','Analise as sentenças a seguir quanto à concordância
dos verbos destacados:
I.Tanto o malabarismo quanto a palhaçaria são práticas
da arte circense.
II.Faz parte da cultura brasileira não só o cinema como o
circo.
III.O circo, com seus artistas, lutou para que a arte fosse
reconhecida como manifestação da cultura brasileira.
IV.Nem o circo nem o grafite deveriam ser excluídos do
reconhecimento como arte popular no Brasil.
Está correta a concordância dos verbos destacados:','{"A": "I, II e III, apenas.", "B": "IV, apenas.", "C": "I e II, apenas.", "D": "III e IV, apenas.", "E": "I, II, III e IV. GEÓGRAFO - 1 4"}'::jsonb,'E','A alternativa E está correta: “I, II, III e IV. GEÓGRAFO - 1 4”. Tema: Concordância verbal e nominal (Português); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;