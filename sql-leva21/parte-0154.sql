insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário','CESGRANRIO','Banco da Amazônia (BASA)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/121419/cesgranrio-2024-banco-da-amazonia-tecnico-bancario-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/121419/cesgranrio-2024-banco-da-amazonia-tecnico-bancario-gabarito.pdf','medio','Bancária','Norte' from (values
('Estatística','Estatística descritiva','Originalmente, uma distribuição possuía cinco dados:
2 7 11 5 3
Um sexto dado foi inserido, de modo que a nova distribui
ção passou a ter moda e mediana iguais.
Qual foi o sexto dado inserido?','{"A": "2", "B": "3", "C": "5", "D": "7", "E": "11 1 (A) Distribuição Percentual das Idades do Grupo de Jovens 5% 20% 50% 25% 16 anos 17 anos 18 anos 19 anos (B) Distribuição Percentual das Idades do Grupo de Jovens 25% 25% 25% 25% 16 anos 17 anos 18 anos 19 anos (C) Distribuição Percentual das Idades do Grupo de Jovens 50% 25% 5% 20% 16 anos 17 anos 18 anos 19 anos (D) Distribuição Percentual das Idades do Grupo de Jovens 1 4 10 5 16 anos 17 anos 18 anos 19 anos (E) Distribuição Percentual das Idades do Grupo de Jovens 25% 50% 20% 5% 16 anos 17 anos 18 anos 19 anos"}'::jsonb,'C','A alternativa C é a correta: “5”. Tema: Estatística descritiva (Estatística); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Atendimento ao Público','Atendimento e vendas','Existem ações que aumentam o valor percebido pelo
cliente de uma agência bancária.
Um exemplo de uma dessas ações é','{"A": "aumentar as vantagens funcionais em detrimento dos benefícios emocionais.", "B": "igualar o custo com os benefícios propostos nas peças de comunicação.", "C": "preocupar-se com o aspecto financeiro envolvido na aquisição dos produtos.", "D": "reduzir o tempo de espera e os aborrecimentos no atendimento.", "E": "simplificar as instalações das agências para demons trar austeridade."}'::jsonb,'D','A alternativa D é a correta: “reduzir o tempo de espera e os aborrecimentos no atendimento.”. Tema: Atendimento e vendas (Atendimento ao Público); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Conhecimentos Bancários','Economia geral','Considere que uma empresa cujo faturamento seja expresso, predominantemente, em moeda nacional (o Real) tenha um
encargo de dívida externa, em Dólares, a ser pago em três meses a partir de hoje. Admita, hipoteticamente, que a taxa de
câmbio R$/US$ seja cotada, hoje, a R$ 5,20/US$, no mercado à vista, mas a empresa só tenha necessidade de deter a
quantia em Dólares, necessária para realizar o pagamento ao credor externo, no dia do vencimento.
Se a empresa objetivar, hoje, efetivar uma operação de hedge, a fim de se proteger, até a data de vencimento, contra os
riscos de depreciação do Real em relação ao Dólar, ela deverá, hoje,','{"A": "evitar qualquer tipo de contrato de compra ou venda de Dólares.", "B": "vender Reais no mercado à vista.", "C": "comprar Reais no mercado à vista.", "D": "vender Dólares no mercado a termo.", "E": "comprar Dólares no mercado a termo."}'::jsonb,'E','A alternativa E é a correta: “comprar Dólares no mercado a termo.”. Tema: Economia geral (Conhecimentos Bancários); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Conhecimentos Bancários','Sistema Financeiro Nacional','Uma empresa S.A. acaba de concluir uma avaliação da
sua gestão de risco, juntamente com o gerente do banco
em que possui conta, e encontrou um item de preocupa
ção. A empresa possui uma incompatibilidade na rentabili
dade de alguns ativos financeiros, em relação ao custo de
seus passivos financeiros. Seus investimentos em títulos
(ativos financeiros) e sua dívida de longo prazo (passivo
financeiro) têm um principal de R$ 1.000.000,00 recebí
veis/pagáveis em 31 de dezembro. Ambos os instrumen
tos têm vencimentos de três anos (não há prêmios ou
descontos em ambos). No entanto, a dívida de longo pra
zo é prefixada e incorre em juros anuais de 8%, enquanto
os títulos em Reais rendem juros pós-fixados indexados
no DI (Depósito Interbancário) de um ano.
Considerando as informações apresentadas, a área de
gestão de risco indicou que a empresa deveria realizar um','{"A": "contrato a termo", "B": "contrato de opção", "C": "swap de índice", "D": "swap de moeda", "E": "swap de taxa de juros"}'::jsonb,'E','A alternativa E é a correta: “swap de taxa de juros”. Tema: Sistema Financeiro Nacional (Conhecimentos Bancários); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Atendimento ao Público','Atendimento e vendas','Ao abrir o site do banco, os seus clientes visualizam a
mensagem: “Os 20 primeiros clientes que investirem no
Fundo Super S estarão isentos de taxas de administra
ção”.
Nesse caso, está sendo usado o gatilho de','{"A": "escassez", "B": "ancoragem", "C": "prova social", "D": "conformidade", "E": "reciprocidade"}'::jsonb,'A','A alternativa A é a correta: “escassez”. Tema: Atendimento e vendas (Atendimento ao Público); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Científico - Tecnologia da Informação','CESGRANRIO','Banco da Amazônia (BASA)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/121420/cesgranrio-2024-banco-da-amazonia-tecnico-cientifico-tecnologia-da-informacao-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/121420/cesgranrio-2024-banco-da-amazonia-tecnico-cientifico-tecnologia-da-informacao-gabarito.pdf','superior','Bancária','Norte' from (values
('Ética no Serviço Público','Prevenção à lavagem de dinheiro','O corpo de funcionários de determinada instituição finan
ceira é submetido a treinamento para prevenção da prá
tica dos crimes de lavagem de dinheiro e ocultação de
bens. Nos termos da Circular Bacen no 3.978/2020, as
instituições financeiras devem implementar e manter po
lítica formulada com base em princípios e diretrizes que
busquem prevenir a sua utilização para as práticas de la
vagem de dinheiro e de financiamento ao terrorismo.
Tal política deve contemplar, por exemplo, diretrizes para
implementação de procedimentos, de monitoramento, se
leção e análise de operações e situações','{"A": "direcionadas", "B": "investigadas", "C": "aparentes", "D": "comprovadas", "E": "suspeitas"}'::jsonb,'E','A alternativa E é a correta: “suspeitas”. Tema: Prevenção à lavagem de dinheiro (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Ética e compliance','Um contador foi convidado a assumir um cargo de gerên
cia em uma instituição financeira, tendo passado a exer
cer suas funções com entusiasmo por ser seu primeiro
cargo executivo após anos de trabalho árduo. Verificou
que sua equipe seria composta por cerca de quarenta
pessoas trabalhando em regime híbrido, parte na agên
cia e parte em regime domiciliar. Desejoso de aproximar
os colaboradores, organizou eventos profissionais para
discutir questões institucionais e realizar atividades gerais
com o objetivo de aproximar todos, inclusive os familiares.
Nos termos do Código de Ética do Banco da Amazônia,
todos são responsáveis por criar um ambiente harmonio
so e por zelar para que atos irregulares não ocorram no
Banco, realizando o princípio da responsabilidade','{"A": "corporativa", "B": "social", "C": "comunitária", "D": "tradicional", "E": "humana"}'::jsonb,'A','A alternativa A é a correta: “corporativa”. Tema: Ética e compliance (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Ética e compliance','Um indivíduo passou a integrar o corpo funcional de uma
instituição financeira, sendo alocado no setor de Recur
sos Humanos. Após análise das necessidades de trei
namento, verificou que existiam carências na integração
de equipes que exerciam atividades diversas, mas com
plementares. Diante disso, programou com o seu setor
atividades de integração para compartilhar experiências
positivas e negativas, buscando conciliar eventuais dife
renças de pensamento.
Nos termos do Código de Ética do Banco da Amazônia,
constitui um dever acreditar que os resultados positivos e o
êxito decorrem da participação conjunta de todos os com
ponentes da Instituição, superando as dificuldades pela','{"A": "amabilidade, criatividade e intensidade das ações", "B": "responsabilidade, alegria e controle das ações", "C": "confiança, senso criativo e qualidade das ações", "D": "diligência, efetividade e especificação das ações", "E": "organização, ordem e progresso das ações"}'::jsonb,'C','A alternativa C é a correta: “confiança, senso criativo e qualidade das ações”. Tema: Ética e compliance (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Atendimento e vendas','O diretor financeiro de uma agência do Banco da Ama
zônia teve diminuída sua equipe por aposentadorias e
desligamentos voluntários que ocorreram em época de
demonstrações financeiras correntes.
Tendo em vista essa realidade, reuniu os colaboradores
para incentivá-los a cumprir os prazos estipulados, uma
vez que, nos termos do Estatuto Social do Banco da Ama
zônia, o Banco deverá elaborar demonstrações financei
ras trimestrais e divulgá-las em','{"A": "lista de clientes", "B": "sítio eletrônico", "C": "informes aos funcionários", "D": "mídia social", "E": "apresentações informais"}'::jsonb,'B','A alternativa B é a correta: “sítio eletrônico”. Tema: Atendimento e vendas (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Assistência social - SUAS','Certa pessoa jurídica foi notificada por agência regulado
ra a apresentar dados necessários à fiscalização e que
dizem respeito às suas atividades e aos seus colabora
dores.
De acordo com a Lei no 13.709/2018, o tratamento de da
dos pessoais poderá ser realizado pelo controlador para o
cumprimento de obrigação legal ou','{"A": "essencial", "B": "recomendada", "C": "definida", "D": "regulatória", "E": "restritiva"}'::jsonb,'D','A alternativa D é a correta: “regulatória”. Tema: Assistência social - SUAS (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
