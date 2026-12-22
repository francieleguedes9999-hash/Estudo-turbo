insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Agente de Combate às Endemias','FURB','Prefeitura Municipal de Timbó/SC',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://concursos.furb.br/concurso/539 | Prova objetiva com gabarito oficial (consulta pública): https://anexos-r2.selecao.net.br/uploads/342/concursos/539/anexos/880fbe67-3feb-433d-8721-a4692b0a4279.zip','medio','Administrativa','Sul' from (values ('Saúde Pública','SUS e atenção básica','Um usuário acompanhado pela atenção primária
apresenta agravamento agudo, necessita de internação
em hospital de atenção terciária e, após estabilização,
precisa de reabilitação especializada e seguimento
longitudinal. Considere as etapas a seguir:
1.A atenção primária, após a alta, analisa o resumo
hospitalar, retoma o seguimento e coordena o acesso à
reabilitação.
2.A atenção primária identifica sinais de agravamento e
organiza o acesso imediato ao hospital de referência.
3.O serviço de atenção secundária inicia a reabilitação
especializada e compartilha a evolução com a atenção
primária.
4.O hospital trata o episódio agudo e encaminha o plano
de alta aos serviços responsáveis pela continuidade do
cuidado.
Assinale a alternativa que apresenta a sequência
adequada dessas etapas:','{"A": "2 − 4 − 1 − 3.", "B": "2 − 1 − 4 − 3.", "C": "1 − 3 − 2 − 4.", "D": "4 − 2 − 3 − 1.", "E": "2 − 4 − 3 − 1."}'::jsonb,'A','A alternativa A está correta: “2 − 4 − 1 − 3.”. Tema: SUS e atenção básica (Saúde Pública); as demais alternativas não correspondem ao comando do enunciado.'),('Saúde Pública','SUS e atenção básica','Quando a organização do cuidado responde sobretudo à
demanda espontânea e à oferta já instalada, tende a ser
__________. Quando parte das necessidades de saúde
do território e combina promoção, prevenção, terapêutica
e reabilitação, torna-se __________. Para evitar
fragmentação, essas práticas precisam ocorrer de forma
__________ entre os pontos da rede.
Assinale a alternativa que preenche correta e
respectivamente as lacunas no excerto:','{"A": "territorializada − orientada pelas necessidades − centralizada.", "B": "centrada na demanda e na oferta − orientada pelos procedimentos − paralela.", "C": "centrada na demanda e na oferta − orientada pelas necessidades − articulada.", "D": "centrada nos procedimentos − orientada pela demanda espontânea − hierarquizada.", "E": "orientada pelas necessidades − centrada nos procedimentos − autônoma."}'::jsonb,'C','A alternativa C está correta: “centrada na demanda e na oferta − orientada pelas necessidades − articulada.”. Tema: SUS e atenção básica (Saúde Pública); as demais alternativas não correspondem ao comando do enunciado.'),('Saúde Pública','SUS e atenção básica','Dois setores municipais dependem um do outro para
concluir determinados atendimentos. Um afirma que
recebe documentos incompletos; o outro sustenta que os
critérios mudam sem aviso. O atraso aumentou e as
conversas passaram a se concentrar na busca pelo setor
culpado. A medida mais consistente nesse contexto é:','{"A": "Nomear um servidor de um dos setores para centralizar os pedidos, resolver dúvidas e decidir qual unidade deverá corrigir cada falha.", "B": "Reunir os setores com dados do processo, ouvir as duas perspectivas, definir responsabilidades, canal de comunicação e acompanhamento. AGENTE DE COMBATE ÀS ENDEMIAS - 1 10", "C": "Realizar uma capacitação sobre respeito e empatia, mantendo o fluxo atual até que o clima entre os servidores apresente melhora.", "D": "Solicitar que cada setor registre os erros do outro por determinado período e encaminhar os relatórios para decisão da chefia.", "E": "Restringir o contato entre os setores aos formulários oficiais e estabelecer prazos fixos antes de discutir as causas dos atrasos."}'::jsonb,'B','A alternativa B está correta: “Reunir os setores com dados do processo, ouvir as duas perspectivas, definir responsabilidades, canal de comunicação e acompanhamento. AGENTE DE COMBATE ÀS ENDEMIAS - 1 10”. Tema: SUS e atenção básica (Saúde Pública); as demais alternativas não correspondem ao comando do enunciado.'),('Português','Interpretação de texto','A respeito dos tempos e modos verbais no texto, analise
as sentenças a seguir:
I.No texto predominam verbos no modo indicativo, uma
vez que são abordados fatos verossímeis, seja no
sentido de já terem ocorrido, seja no sentido de estarem
em curso. É o que se observa, por exemplo, nos 1º, 5º e
6º parágrafos.
II.Nos 3º e 4º parágrafos, apesar de tratarem de uma
probabilidade/possibilidade, os verbos estão
predominantemente no presente do indicativo. Isso é
possível, entre outros fatores, porque as informações
científicas contidas no 2º parágrafo sustentam essa
quase certeza de que os eventos ocorrerão da forma
como estão descritos.
III.Nos 3º e 4º parágrafos, os verbos em destaque
também poderiam ser conjugados no futuro do pretérito
do indicativo, sem prejuízo no sentido do texto.
É correto o que se afirma em:','{"A": "I, II e III.", "B": "I e III, apenas.", "C": "I e II, apenas.", "D": "III, apenas.", "E": "II, apenas."}'::jsonb,'C','A alternativa C está correta: “I e II, apenas.”. Tema: Interpretação de texto (Português); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;