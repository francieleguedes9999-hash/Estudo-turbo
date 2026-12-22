insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Médico do Trabalho (Rio Grande do Sul)','CESGRANRIO','Caixa Econômica Federal',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/121042/cesgranrio-2024-caixa-medico-do-trabalho-rio-grande-do-sul-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial da reaplicação RS (sem anuladas listadas)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/121042/cesgranrio-2024-caixa-medico-do-trabalho-rio-grande-do-sul-gabarito.pdf','superior','Bancária','Sul' from (values
('Ética no Serviço Público','Ética e compliance','A Lei Geral de Proteção de Dados Pessoais (LGPD) do
Brasil dispõe sobre o tratamento de dados feito por pes
soa física ou jurídica de direito público ou privado e deter
minou um significativo avanço no que tange à proteção
dos dados pessoais. As atividades de tratamento de da
dos pessoais devem observar a boa-fé e vários princípios,
como, por exemplo, o princípio da adequação.
Esse princípio implica a','{"A": "realização do tratamento para propósitos legítimos, específicos, explícitos e informados ao titular, sem possibilidade de tratamento posterior de forma incom patível com essas finalidades.", "B": "compatibilidade do tratamento com as finalidades in formadas ao titular, de acordo com o contexto do tra tamento.", "C": "garantia, aos titulares, de consulta facilitada e gratuita sobre a forma e a duração do tratamento, bem como sobre a integralidade de seus dados pessoais.", "D": "garantia, aos titulares, de exatidão, clareza, relevância e atualização dos dados, de acordo com a necessida de e para o cumprimento da finalidade de seu trata mento.", "E": "garantia, aos titulares, de informações claras, precisas e facilmente acessíveis sobre a realização do trata mento e os respectivos agentes de tratamento, obser vados os segredos comercial e industrial."}'::jsonb,'B','A alternativa B é a correta: “compatibilidade do tratamento com as finalidades in formadas ao titular, de acordo com o contexto do tra tamento.”. Tema: Ética e compliance (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Português','Pontuação','Considerando-se o emprego da vírgula, a frase que aten
de plenamente ao que prevê o padrão formal escrito da
língua portuguesa é:','{"A": "A Finlândia apresenta ótimos resultados na educação básica e o Brasil, precisa melhorar.", "B": "A Finlândia, país europeu de 5,5 milhões de habitan tes tem um sistema educacional eficiente.", "C": "Noruega, Dinamarca, Estônia, Irlanda e Suécia se guem a trajetória educacional da Finlândia.", "D": "No ritmo em que a tecnologia avança, logo não será necessário, que verifiquemos a fidedignidade das in formações veiculadas nas redes sociais.", "E": "A inclusão da disciplina de combate à desinformação nas escolas, promoveu a conscientização sobre o consumo indiscriminado de informação nas redes."}'::jsonb,'C','A alternativa C é a correta: “Noruega, Dinamarca, Estônia, Irlanda e Suécia se guem a trajetória educacional da Finlândia.”. Tema: Pontuação (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Português','Currículo e BNCC','POSSA, J. Finlândia inclui disciplina de “combate à desinforma
ção” nas escolas. Gizmodo/Uol. Disponível em: https://gizmodo.
uol.com.br/finlandia-inclui-disciplina-de-combate-a-desinforma
cao-nas-escolas/amp/. Acesso em: 18 maio 2024. Adaptado.
1
Ao tratar da inserção da disciplina “alfabetização midiáti
ca” no currículo escolar, desde as séries primárias, na Fin
lândia, esse texto contribui para disseminar a ideia de que','{"A": "a desinformação deve ser combatida com educação de qualidade e formação crítica.", "B": "os jovens são a parcela da população mais vulnerável a notícias falsas.", "C": "os alunos deveriam editar seus próprios vídeos e ima gens nas aulas.", "D": "a sociedade precisa ter mais confiança no trabalho do governo.", "E": "a compreensão leitora está em declínio entre os es tudantes. 2"}'::jsonb,'C','A alternativa C é a correta: “os alunos deveriam editar seus próprios vídeos e ima gens nas aulas.”. Tema: Currículo e BNCC (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Português','Currículo e BNCC','De acordo com o Manual de Redação da Presidência da
República, os textos oficiais devem ter como característi
ca a impessoalidade.
A frase que contraria essa norma é:','{"A": "É preciso educar para a formação de cidadãos críti cos.", "B": "Deve-se ter a leitura como prática sistemática em sala de aula.", "C": "A disciplina de “alfabetização midiática” foi incluída no currículo escolar.", "D": "Apoiamos a nova grade curricular investindo na for mação dos professores.", "E": "Há a necessidade de formalizar o trabalho pedagógi co de combate à desinformação."}'::jsonb,'D','A alternativa D é a correta: “Apoiamos a nova grade curricular investindo na for mação dos professores.”. Tema: Currículo e BNCC (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário Novo (Rio Grande do Sul)','CESGRANRIO','Caixa Econômica Federal',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/121040/cesgranrio-2024-caixa-tecnico-bancario-novo-rio-grande-do-sul-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 07/10/2024 (pós-recursos, reaplicação RS)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/121040/cesgranrio-2024-caixa-tecnico-bancario-novo-rio-grande-do-sul-gabarito.pdf','medio','Bancária','Sul' from (values
('Ética no Serviço Público','Atendimento e vendas','As instituições financeiras devem estruturar procedimen
tos de monitoramento e seleção de operações que pos
sam configurar indícios de ocorrência dos crimes de “lava
gem” ou ocultação de bens, direitos e valores.
Segundo a Carta Circular no 4.001/2020, incluem-se nas
hipóteses para procedimentos de monitoramento e sele
ção as situações relacionadas às operações em espécie
em moeda estrangeira, com cartões pré-pagos em moeda
estrangeira e com cheques de viagem que envolvam','{"A": "negociações de moeda estrangeira em espécie ou de cheques de viagem denominados em moeda estran geira, compatíveis com a natureza da operação.", "B": "negociações envolvendo taxas de câmbio com varia ção não significativa em relação às praticadas pelo mercado.", "C": "utilização, carga ou recarga de cartão pré-pago, em valor compatível com a capacidade financeira, ativida de ou perfil do cliente.", "D": "utilização de uma única fonte de recursos para carga e recarga de cartões pré-pagos.", "E": "carga e recarga de cartões pré-pagos, seguidas ime diatamente por saques em caixas eletrônicos."}'::jsonb,'E','A alternativa E é a correta: “carga e recarga de cartões pré-pagos, seguidas ime diatamente por saques em caixas eletrônicos.”. Tema: Atendimento e vendas (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Conhecimentos Bancários','Sistema Financeiro Nacional','O portal Terra noticiou em 01 de abril de 2024 que
O primeiro trimestre trouxe um gosto amargo para
quem apostou na apreciação do real. Após fechar 2023
com queda de 8,08%, na casa de R$ 4,85, o dólar en
cerrou os três primeiros meses de 2024 com ganhos de
3,34% e acima dos R$ 5,00. Uma ala do mercado vê
espaço para uma recuperação da moeda brasileira nos
próximos meses, mas não se vislumbra a possibilidade
de um dólar na casa de R$ 4,70 ou muito menos ao
redor de R$ 4,50, como chegou a ser cogitado no fim
do ano passado. Apesar dos ruídos políticos locais, o
grande indutor da alta do dólar foi a mudança das ex
pectativas em torno da política monetária americana. E
são justamente as apostas tanto para o primeiro corte
de taxa de juros pelo Federal Reserve quanto para o
alívio monetário total nos EUA neste ano que terão pa
pel preponderante no comportamento do real.
Disponível em: https://www.terra.com.br/economia/valorizacao
-do-real-vai-depender-de-decisoes-do-banco-central-americano
-sobre-a-taxa-de-juros,ff86976a6732d940eed6d19c2b969209a
5jpemdx.html?utm_source=clipboard. Acesso em: 23 maio 2024.
A notícia afirma que as decisões sobre os juros nos EUA
terão um papel preponderante no comportamento do Real,
pois, tudo o mais constante, quando o Federal Reserve
adota uma política monetária','{"A": "contracionista, a economia americana tende a atrair fluxos de capitais financeiros, valorizando o Dólar frente às demais moedas.", "B": "contracionista, a economia americana tende a afastar os fluxos de capitais financeiros, desvalorizando o Dó lar frente às demais moedas.", "C": "contracionista, o endividamento americano se eleva, desvalorizando o Dólar frente às demais moedas.", "D": "expansionista, o endividamento americano se reduz, valorizando o Dólar frente às demais moedas.", "E": "expansionista, o consumo americano aumenta, atrain do novos capitais e valorizando o Dólar frente às de mais moedas."}'::jsonb,'A','A alternativa A é a correta: “contracionista, a economia americana tende a atrair fluxos de capitais financeiros, valorizando o Dólar frente às demais moedas.”. Tema: Sistema Financeiro Nacional (Conhecimentos Bancários); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário Novo - Tecnologia da Informação (Rio Grande do Sul)','CESGRANRIO','Caixa Econômica Federal',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/121041/cesgranrio-2024-caixa-tecnico-bancario-novo-tecnologia-da-informacao-rio-grande-do-sul-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 07/10/2024 (pós-recursos, reaplicação RS)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/121041/cesgranrio-2024-caixa-tecnico-bancario-novo-tecnologia-da-informacao-rio-grande-do-sul-gabarito.pdf','medio','Bancária','Sul' from (values
('Ética no Serviço Público','Gestão e governança pública','Ao avistar um antigo desafeto aproximar-se da entrada da
agência bancária, o gerente da instituição financeira aciona o sensor da porta giratória, a fim de retê-lo e submetê-
-lo a uma embaraçosa situação de revista pessoal.
A conduta do gerente bancário, de acordo com os princípios constitucionais da Administração Pública,','{"A": "respeita o princípio da segurança institucional.", "B": "respeita o princípio da eficiência.", "C": "contraria o princípio da hierarquia.", "D": "contraria o princípio da publicidade.", "E": "contraria o princípio da impessoalidade."}'::jsonb,'E','A alternativa E é a correta: “contraria o princípio da impessoalidade.”. Tema: Gestão e governança pública (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Atendimento e vendas','As instituições financeiras devem estruturar procedimentos de monitoramento e seleção de operações que possam configurar indícios de ocorrência dos crimes de “lavagem” ou ocultação de bens, direitos e valores.
Segundo a Carta Circular no 4.001/2020, incluem-se nas
hipóteses para procedimentos de monitoramento e seleção as situações relacionadas às operações em espécie
em moeda estrangeira, com cartões pré-pagos em moeda
estrangeira e com cheques de viagem que envolvam','{"A": "negociações de moeda estrangeira em espécie ou de cheques de viagem denominados em moeda estran- geira, compatíveis com a natureza da operação.", "B": "negociações envolvendo taxas de câmbio com varia- ção não significativa em relação às praticadas pelo mercado.", "C": "utilização, carga ou recarga de cartão pré-pago, em valor compatível com a capacidade financeira, ativida- de ou perfil do cliente.", "D": "utilização de uma única fonte de recursos para carga e recarga de cartões pré-pagos.", "E": "carga e recarga de cartões pré-pagos, seguidas ime- diatamente por saques em caixas eletrônicos."}'::jsonb,'E','A alternativa E é a correta: “carga e recarga de cartões pré-pagos, seguidas ime- diatamente por saques em caixas eletrônicos.”. Tema: Atendimento e vendas (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Ética e compliance','Um colaborador do sistema da Caixa Econômica Federal
(CEF) é nomeado para participar de comissão que busca
conciliar conflitos existentes nas várias equipes de trabalho, eliminando os problemas que podem afetar o ambiente e a produtividade. Em um desses eventos, verifica
conflito entre normas de conduta existentes no âmbito da
Caixa Econômica Federal e normas previstas no Código
de Ética de outras subsidiárias.
No caso em que há disposições conflitantes entre o Código de Ética, Conduta e Integridade das Subsidiárias e o
Código da CEF, fica estabelecido que','{"A": "prevalece o Código da CEF.", "B": "prevalece o Código da subsidiária.", "C": "ocorre a conciliação entre os dois códigos.", "D": "ocorre a mediação entre os dois códigos.", "E": "ocorre a intervenção da Diretoria."}'::jsonb,'A','A alternativa A é a correta: “prevalece o Código da CEF.”. Tema: Ética e compliance (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
