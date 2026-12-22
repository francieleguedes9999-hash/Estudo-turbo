insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2019,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2019 (reaplicação/PPL, 1º dia, questão 23): https://download.inep.gov.br/educacao_basica/enem/provas/2019/2019_PV_reaplicacao_PPL_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/educacao_basica/enem/ppl/2019/gabaritos/gabarito_1_dia_caderno_1_azul_2_aplicacao.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Interpretação de texto','Qual a diferença entre publicidade e propaganda?
Esses dois termos não são sinônimos, embora sejam usados indistintamente no Brasil. Propaganda é a atividade associada à divulgação de ideias (políticas, religiosas, partidárias etc.) para influenciar um comportamento. Alguns exemplos podem ilustrar, como o famoso Tio Sam, criado para incentivar jovens a se alistar no exército dos EUA; ou imagens criadas para “demonizar” os judeus, espalhadas na Alemanha pelo regime nazista; ou um pôster promovendo o poderio militar da China comunista. No Brasil, um exemplo regular de propaganda são as campanhas políticas em período pré-eleitoral.
Já a publicidade, em sua essência, quer dizer tornar algo público. Com a Revolução Industrial, a publicidade ganhou um sentido mais comercial e passou a ser uma ferramenta de comunicação para convencer o público a consumir um produto, serviço ou marca. Anúncios para venda de carros, bebidas ou roupas são exemplos de publicidade.
VASCONCELOS, Y. Disponível em: https://mundoestranho.abril.com.br.
Acesso em: 22 ago. 2017 (adaptado).
A função sociocomunicativa desse texto é','{"A": "ilustrar como uma famosa figura dos EUA foi criada para incentivar jovens a se alistar no exército.", "B": "explicar como é feita a publicidade na forma de anúncios para venda de carros, bebidas ou roupas.", "C": "convencer o público sobre a importância do consumo.", "D": "esclarecer dois conceitos usados no senso comum.", "E": "divulgar atividades associadas à disseminação de ideias."}'::jsonb,'D','Alternativa D: esclarecer dois conceitos usados no senso comum. A resposta deve estar sustentada pelo texto-base, sem extrapolar o que ele afirma.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2019,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2019 (reaplicação/PPL, 1º dia, questão 10): https://download.inep.gov.br/educacao_basica/enem/provas/2019/2019_PV_reaplicacao_PPL_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/educacao_basica/enem/ppl/2019/gabaritos/gabarito_1_dia_caderno_1_azul_2_aplicacao.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Interpretação de texto','É através da linguagem que uma sociedade se comunica e retrata o conhecimento e entendimento de si própria e do mundo que a cerca. É na linguagem que se refletem a identificação e a diferenciação de cada comunidade e também a inserção do indivíduo em diferentes agrupamentos, estratos sociais, faixas etárias, gêneros, graus de escolaridade. A fala tem, assim, um caráter emblemático, que indica se o falante é brasileiro ou português, francês ou italiano, alemão ou holandês, americano ou inglês, e, mais ainda, sendo brasileiro, se é nordestino, sulista ou carioca. A linguagem também oferece pistas que permitem dizer se o locutor é homem ou mulher, se é jovem ou idoso, se tem curso primário, universitário ou se é iletrado. E, por ser um parâmetro que permite classificar o indivíduo de acordo com sua nacionalidade e naturalidade, sua condição econômica ou social e seu grau de instrução, é frequentemente usado para discriminar e estigmatizar o falante.
LEITE, Y.; CALLOU, D. Como falam os brasileiros.
Rio de Janeiro: Jorge Zahar, 2002.
Nesse texto acadêmico, as autoras fazem uso da linguagem formal para','{"A": "estabelecer proximidade com o leitor.", "B": "atingir pessoas de vários níveis sociais.", "C": "atender às características do público leitor.", "D": "caracterizar os diferentes falares brasileiros.", "E": "atrair leitores de outras áreas do conhecimento."}'::jsonb,'C','Alternativa C: atender às características do público leitor. A resposta deve estar sustentada pelo texto-base, sem extrapolar o que ele afirma.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2019,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2019 (reaplicação/PPL, 2º dia, questão 152): https://download.inep.gov.br/educacao_basica/enem/provas/2019/2019_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/educacao_basica/enem/ppl/2019/gabaritos/gabarito_2_dia_caderno_5_amarelo_2_aplicacao.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Funções e gráficos','No desenvolvimento de um novo remédio, pesquisadores monitoram a quantidade Q de uma substância circulando na corrente sanguínea de um paciente, ao longo do tempo t. Esses pesquisadores controlam o processo, observando que Q é uma função quadrática de t. Os dados coletados nas duas primeiras horas foram:
t (hora) 0 1 2
Q (miligrama) 1 4 6
Para decidir se devem interromper o processo, evitando riscos ao paciente, os pesquisadores querem saber, antecipadamente, a quantidade da substância que estará circulando na corrente sanguínea desse paciente após uma hora do último dado coletado.
Nas condições expostas, essa quantidade (em miligrama) será igual a','{"A": "4.", "B": "7.", "C": "8.", "D": "9.", "E": "10."}'::jsonb,'B','Alternativa B: 7. Uma função relaciona cada valor de entrada a um único valor de saída.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2019,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2019 (reaplicação/PPL, 2º dia, questão 149): https://download.inep.gov.br/educacao_basica/enem/provas/2019/2019_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/educacao_basica/enem/ppl/2019/gabaritos/gabarito_2_dia_caderno_5_amarelo_2_aplicacao.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Porcentagem e matemática financeira','Para a compra de um repelente eletrônico, uma pessoa fez uma pesquisa nos mercados de seu bairro. Cada tipo de repelente pesquisado traz escrito no rótulo da embalagem as informações quanto à duração, em dia, associada à quantidade de horas de utilização por dia. Essas informações e o preço por unidade foram representados no quadro.
Tipo Duração
Horas por dia
Preço em real
em dia
de utilização
I 30 12 12,00
II 32 9 9,00
III 40 10 10,00
IV 44 8 11,00
V 48 8 12,00
A pessoa comprará aquele que apresentar o menor custo diário, quando ligado durante 8 horas por dia. Nessas condições, o repelente eletrônico que essa pessoa comprará é do tipo','{"A": "I.", "B": "II.", "C": "III.", "D": "IV.", "E": "V."}'::jsonb,'C','Alternativa C: III. Porcentagem é uma razão de denominador 100 aplicada sobre o valor de referência.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2019,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2019 (aplicação regular, 2º dia, questão 176): https://download.inep.gov.br/educacao_basica/enem/provas/2019/2019_PV_impresso_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/educacao_basica/enem/gabaritos/2019/gabarito_2_dia_caderno_5_amarelo_aplicacao_regular.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Probabilidade e estatística','Texto para a questão:
Em um determinado ano, os computadores da receita federal de um país identificaram como inconsistentes 20% das declarações de imposto de renda que lhe foram encaminhadas. Uma declaração é classificada como inconsistente quando apresenta algum tipo de erro ou conflito nas informações prestadas. Essas declarações consideradas inconsistentes foram analisadas pelos auditores, que constataram que 25% delas eram fraudulentas. Constatou-se ainda que, dentre as declarações que não apresentaram inconsistências, 6,25% eram fraudulentas.

Qual é a probabilidade de, nesse ano, a declaração de um contribuinte ser considerada inconsistente, dado que ela era fraudulenta?','{"A": "0,0500", "B": "0,1000", "C": "0,1125", "D": "0,3125", "E": "0,5000"}'::jsonb,'E','Alternativa E: 0,5000. Probabilidade é a razão entre casos favoráveis e casos possíveis; média resume um conjunto de dados.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2019,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2019 (reaplicação/PPL, 2º dia, questão 166): https://download.inep.gov.br/educacao_basica/enem/provas/2019/2019_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/educacao_basica/enem/ppl/2019/gabaritos/gabarito_2_dia_caderno_5_amarelo_2_aplicacao.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Geometria plana','Texto para a questão:
Uma empresa de transporte disponibiliza, para embalagem de encomendas, caixas de papelão no formato de paralelepípedo retoretângulo, conforme dimensões no quadro.
Modelo da caixa Comprimento (cm) Largura (cm) Altura (cm) 1 12 12 13 2 23 20 25 3 25 25 25 4 26 25 24 5 23 26 26
Para embalar uma encomenda, contendo um objeto esférico com 11 cm de raio, essa empresa adota como critério a utilização da caixa, dentre os modelos disponíveis, que comporte, quando fechada e sem deformá-la, a encomenda e que possua a menor área de superfície total.

Desconsidere a espessura da caixa. Nessas condições, qual dos modelos apresentados deverá ser o escolhido pela empresa?','{"A": "1", "B": "2", "C": "3", "D": "4", "E": "5 Unidade de álcool 1 24 2,4 80 8 80 8 80 8 BAIXO Menor que 14 unidades por semana Menor que 21 unidades por semana Disponível em: http://g1.globo.com. Acesso em: 30 jul. 2012 (adaptado)."}'::jsonb,'E','Alternativa E: 5 Unidade de álcool 1 24 2,4 80 8 80 8 80 8 BAIXO Menor que 14 unidades por semana Menor que 21 unidades por semana Disponível em: http://g1.globo.com. Acesso em: 30 jul. 2012 (adaptado). Na geometria plana, áreas e perímetros dependem das medidas e das propriedades das figuras.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2019,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2019 (reaplicação/PPL, 2º dia, questão 165): https://download.inep.gov.br/educacao_basica/enem/provas/2019/2019_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/educacao_basica/enem/ppl/2019/gabaritos/gabarito_2_dia_caderno_5_amarelo_2_aplicacao.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Números e operações','O esquema apresenta a concentração de álcool presente em cada 200 mL de diferentes tipos de bebidas.
Álcool
Limites para o consumo de bebidas alcoólicas
Bebida Concentração
Grama de álcool
de álcool
Cerveja
10
5%
Vinho
12%
200 mL
Uísque
40%
Vodca
40%
Cachaça
40%
Unidades de álcool e males à saúde
RISCO MULHERES HOMENS
MÉDIO 15 a 35 unidades por semana 22 a 50 unidades por semana
ALTO Mais que 36 unidades por semana Mais que 51 unidades por semana
De acordo com as informações, indique qual o número máximo de taças de vinho, de 300 mL, que podem ser consumidas, semanalmente, por uma mulher que se enquadre no grupo de médio risco.','{"A": "0", "B": "4", "C": "7", "D": "9", "E": "14"}'::jsonb,'D','Alternativa D: 9. Operações com números seguem propriedades que permitem simplificar o cálculo.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2019,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2019 (reaplicação/PPL, 2º dia, questão 136): https://download.inep.gov.br/educacao_basica/enem/provas/2019/2019_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/educacao_basica/enem/ppl/2019/gabaritos/gabarito_2_dia_caderno_5_amarelo_2_aplicacao.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Análise combinatória','O boliche é um esporte cujo objetivo é derrubar, com uma bola, uma série de pinos alinhados em uma pista. A professora de matemática organizou um jogo de boliche em que os pinos são garrafas que possuem rótulos com números, conforme mostra o esquema.
6 8 75%
34% 0,75
4,3
9 12
4 3
6,8
3 4
3,4
O aluno marca pontos de acordo com a soma das quantidades expressas nos rótulos das garrafas que são derrubadas. Se dois ou mais rótulos representam a mesma quantidade, apenas um deles entra na contagem dos pontos. Um aluno marcou 7,55 pontos em uma jogada. Uma das garrafas que ele derrubou tinha o rótulo 6,8.
A quantidade máxima de garrafas que ele derrubou para obter essa pontuação é igual a','{"A": "2.", "B": "3.", "C": "4.", "D": "5.", "E": "6."}'::jsonb,'E','Alternativa E: 6. A combinatória conta agrupamentos conforme a ordem importa ou não.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
