insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista - Administração','CESGRANRIO','BNDES',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/120225/cesgranrio-2024-bndes-analista-administracao-manha-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/120225/cesgranrio-2024-bndes-analista-administracao-manha-gabarito.pdf','superior','Bancária','Nacional' from (values
('Administração Geral','Economia geral','O modelo CAPM (Capital Asset Pricing Model) é muito
utilizado nas diversas operações do mercado de capitais,
integrando o processo de avaliação para tomada de de
cisões.
Nesse modelo, o incremento necessário ao retorno de um
ativo que remunera adequadamente seu risco sistemático
é denominado coeficiente','{"A": "alfa", "B": "beta", "C": "zeta", "D": "randômico", "E": "de determinação"}'::jsonb,'A','A alternativa A é a correta: “alfa”. Tema: Economia geral (Administração); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Administração Geral','Engenharia civil','O conhecimento das limitações dos indicadores econômi
co-financeiros é importante para evitar decisões basea
das em conclusões superficiais. Essas limitações podem
ocultar riscos, levando a interpretações errôneas.
Em termos de estrutura da posição patrimonial e financei
ra de uma empresa S.A., um indicador que NÃO apresen
ta relação simétrica de temporalidade entre os elementos
do numerador e do denominador é o(a)','{"A": "capital circulante líquido", "B": "liquidez geral", "C": "liquidez corrente", "D": "necessidade de capital de giro", "E": "saldo em tesouraria"}'::jsonb,'B','A alternativa B é a correta: “liquidez geral”. Tema: Engenharia civil (Administração); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Administração Geral','Processo administrativo','Determinada instituição financeira utiliza recursos do Fun
do de Amparo ao Trabalhador (FAT) para conceder em
préstimos a vários setores da economia com remunera
ção determinada pela legislação.
Nos termos da Lei no 13.483/2017, sendo o empréstimo
com prazo de cinco anos, deve incidir a Taxa prefixada ou
a Taxa de','{"A": "Longo Prazo", "B": "Juros do Tesouro", "C": "Preferência Legal", "D": "Programa Especial", "E": "Aproveitamento Econômico"}'::jsonb,'A','A alternativa A é a correta: “Longo Prazo”. Tema: Processo administrativo (Administração); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Administração Geral','Meio ambiente e sustentabilidade','Em diversos países, na atualidade, a política fiscal tem
sido norteada por regras relacionadas à variação real
das receitas e despesas do setor público, com o objetivo
de assegurar a sustentabilidade da dívida bruta do setor
público (como proporção do PIB) no longo prazo. As se
guintes regras podem caracterizar a política fiscal de uma
economia em cada ano:
I – Limites para a variação real das despesas primárias.
II – Limites para a variação real das despesas com juros
incidentes sobre o estoque total da dívida bruta do
setor público, como proporção do PIB.
III – Meta para a obtenção de resultado fiscal primário.
IV – Fixação de nível máximo para o estoque total da dí
vida bruta do setor público, como proporção do PIB.
O regime fiscal brasileiro vigente, também conhecido
como “novo arcabouço fiscal”, instituído pela Lei Comple
mentar no 200/2023, contempla a(s) regra(s) prevista(s)
em','{"A": "I, apenas.", "B": "I e II, apenas.", "C": "I e III, apenas.", "D": "I, III e IV, apenas.", "E": "I, II, III e IV."}'::jsonb,'C','A alternativa C é a correta: “I e III, apenas.”. Tema: Meio ambiente e sustentabilidade (Administração); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Administração Geral','Química geral','Uma organização voltada ao apoio a micro e pequenas
empresas, após meses de análise e planejamento, deci
diu criar uma plataforma que agrega programas nacionais
e regionais voltados a empresas nascentes (startups). A
plataforma congregará atividades de treinamento e con
sultoria relacionadas a todas as etapas do desenvolvi
mento de uma empresa, desde o surgimento do conceito,
passando por operação e tração. Ao agregar iniciativas
de fortalecimento de negócios de base tecnológica, seu
objetivo é garantir a criação de elos de valor em termos
de coordenação e controle entre as diferentes atividades
primárias e de apoio de uma startup.
Considerando-se o objetivo da plataforma, a estratégia da
referida organização centrou-se no conceito de','{"A": "cadeia de valor", "B": "estratégia emergente", "C": "contrato de longo prazo", "D": "rivalidade entre concorrentes", "E": "diversificação não relacionada"}'::jsonb,'A','A alternativa A é a correta: “cadeia de valor”. Tema: Química geral (Administração); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Administração Geral','Normas Regulamentadoras - NRs','A crise global de 2008 e a crise da pandemia da covid-19,
em 2020, foram, ambas, crises deflagradas por choques,
que, posteriormente, acarretaram severa contração eco
nômica e aumento das taxas de desemprego na maioria
dos países.
A principal característica que distingue ambas as crises
econômicas é que a crise da pandemia da covid-19 teve
como fator deflagrador original','{"A": "o estouro de bolhas especulativas no mercado de ações.", "B": "o excesso de endividamento do setor privado.", "C": "o excesso de endividamento do setor público.", "D": "um choque inflacionário, causado por excesso de de manda agregada.", "E": "um choque exógeno imprevisível, causado por fatores extraeconômicos."}'::jsonb,'E','A alternativa E é a correta: “um choque exógeno imprevisível, causado por fatores extraeconômicos.”. Tema: Normas Regulamentadoras - NRs (Administração); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista - Arquivologia Digital','CESGRANRIO','BNDES',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/120230/cesgranrio-2024-bndes-analista-arquivologia-digital-manha-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/120230/cesgranrio-2024-bndes-analista-arquivologia-digital-manha-gabarito.pdf','superior','Bancária','Nacional' from (values
('Arquivologia','Arquivologia e gestão documental','Um conjunto documental de uma empresa é acumulado
por meio da sua atividade prática, administrativa, jurídica,
entre outras.
O arquivista representa o contexto de produção e a or
ganicidade entre o arquivo e o seu produtor, por meio da
seguinte função:','{"A": "avaliação", "B": "aquisição", "C": "conservação", "D": "classificação", "E": "difusão"}'::jsonb,'D','A alternativa D é a correta: “classificação”. Tema: Arquivologia e gestão documental (Arquivologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Arquivologia','Ética e compliance','O Conselho Nacional de Arquivos (Conarq) estabele
ceu diretrizes para a implementação de repositórios di
gitais confiáveis para a transferência e recolhimento de
documentos arquivísticos digitais para instituições arqui
vísticas dos órgãos e entidades integrantes do Sistema
Nacional de Arquivos (Sinar). Dentre as definições esta
belecidas, há uma que se refere à credibilidade de um
documento arquivístico, enquanto afirmação de um fato, e
existe quando um documento arquivístico pode sustentar
o fato ao qual se refere, e é estabelecida pelo exame da
completeza, da forma do documento e do grau de controle
exercido no seu processo de criação.
Essa é a definição de','{"A": "autenticidade", "B": "confiabilidade", "C": "confidencialidade", "D": "disponibilidade", "E": "integridade"}'::jsonb,'B','A alternativa B é a correta: “confiabilidade”. Tema: Ética e compliance (Arquivologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Arquivologia','Arquivologia e gestão documental','O setor de pessoal de uma rede de lojas de departamen
tos abriga um conjunto documental referente às suas ati
vidades.
Dentre os documentos que fazem parte desse conjunto,
um é considerado arquivístico, sendo constituído por','{"A": "exemplares do Diário Oficial", "B": "registro de frequência dos empregados", "C": "folhetos de propaganda de mobiliário", "D": "catálogo de ramais da empresa", "E": "calendário de feriados nacionais"}'::jsonb,'B','A alternativa B é a correta: “registro de frequência dos empregados”. Tema: Arquivologia e gestão documental (Arquivologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Arquivologia','Ética e compliance','Os documentos arquivísticos são fundamentais para
atender ao poder fiscalizatório do Estado. Para que o ar
quivista possa tomar decisão com relação a como prover
a manutenção dos documentos com esse fim, ele precisa
considerar a realização da digitalização, seguindo a legis
lação.
Considere as seguintes afirmativas quanto à digitalização:
I – os documentos digitalizados têm o mesmo efeito ju
rídico dos documentos microfilmados;
II – os documentos digitais têm o mesmo valor probató
rio dos documentos originais;
III – se for constatada a integridade dos documentos
após a digitalização, os originais podem ser destruí
dos, sem exceção.
Está correto o que se afirma em','{"A": "II, apenas.", "B": "I e II, apenas.", "C": "I e III, apenas.", "D": "II e III, apenas.", "E": "I, II e III."}'::jsonb,'B','A alternativa B é a correta: “I e II, apenas.”. Tema: Ética e compliance (Arquivologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
