insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Arquiteto','CESGRANRIO','Caixa Econômica Federal',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/145282/cesgranrio-2026-caixa-arquiteto-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 19/02/2026 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/145282/cesgranrio-2026-caixa-arquiteto-gabarito.pdf','superior','Bancária','Nacional' from (values
('Arquitetura','Licitações - Lei 14.133','No Brasil, a Política Nacional de Saneamento Básico es
tabelece que os consórcios intermunicipais de saneamen
to básico terão como objetivo, exclusivamente, a(o)','{"A": "gestão da limpeza, da drenagem, do esgotamento sa nitário e do manejo dos resíduos sólidos originários de atividades comerciais, industriais e de serviços, cuja responsabilidade é atribuída por lei ao gerador.", "B": "formalização de contrato de programa com sociedade de economia mista ou empresa pública e a subdele gação do serviço prestado pela autarquia intermunici pal sem prévio procedimento licitatório.", "C": "licitação e contratação de parceria público-privada, caso não haja previsão contratual ou autorização ex pressa do titular dos serviços, podendo subdelegar o objeto contratado até 35% do valor do contrato.", "D": "financiamento das iniciativas de implantação de me didas estruturais de abastecimento de água potável, esgotamento sanitário, limpeza urbana, manejo de re síduos sólidos, drenagem e manejo de águas pluviais.", "E": "estabelecimento das normas de referência para a re gulação dos serviços em nível nacional, a fixação dos parâmetros de qualidade e eficiência, e padronização da política tarifária e medição individualizada."}'::jsonb,'D','A alternativa D é a correta: “financiamento das iniciativas de implantação de me didas estruturais de abastecimento de água potável, esgotamento sanitário, limpeza urbana, manejo de re síduos sólidos, drenagem e manejo de águas pluviais.”. Tema: Licitações - Lei 14.133 (Arquitetura); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Arquitetura','Arquitetura e urbanismo','O Objetivo de Desenvolvimento Sustentável 11, sobre
Cidades e Comunidades Sustentáveis, propõe tornar as
cidades e os assentamentos humanos inclusivos, segu
ros, resilientes e sustentáveis.
Dentre outras ações, o objetivo propõe que estados e mu
nicípios promovam','{"A": "maior produtividade da agropecuária para erradicar a fome nas cidades.", "B": "intensificação do combate ao tráfico de drogas e urba nização de favelas.", "C": "realocação das populações socialmente vulneráveis de áreas costeiras para várzeas urbanas.", "D": "privatização de empresas de saneamento para maior eficiência na despoluição dos rios urbanos.", "E": "aumento da urbanização igualitária e incentivo ao transporte público acessível."}'::jsonb,'E','A alternativa E é a correta: “aumento da urbanização igualitária e incentivo ao transporte público acessível.”. Tema: Arquitetura e urbanismo (Arquitetura); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Arquitetura','Arquitetura e urbanismo','Para executar um determinado desenho usando o
Autocad, um estagiário consultou sua supervisora, pois
precisava localizar certos pontos da geometria como tan
gentes e centros. Ela indicou o comando que poderia ser
usado para garantir precisão e disse ainda que ele pode
ria usar um atalho para ativar e desativar esse comando.
O comando e o atalho indicados pela supervisora são,
respectivamente,','{"A": "ADCENTER e F10", "B": "REGEN e F6", "C": "REGEN e CTRL+8", "D": "OSNAP e CTRL+2", "E": "OSNAP e F3"}'::jsonb,'E','A alternativa E é a correta: “OSNAP e F3”. Tema: Arquitetura e urbanismo (Arquitetura); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Arquitetura','Ética e compliance','A Caixa Econômica Federal é uma instituição financeira
sob a forma de empresa pública, dotada de personalida
de jurídica e de direito privado, com patrimônio próprio e
autonomia administrativa, vinculada ao Ministério da Fa
zenda. De acordo com a Lei no 13.303, de 2016, e suas
alterações, esse tipo de empresa deve adotar práticas de
gestão de riscos e de controle interno, dentre as quais
está o treinamento periódico sobre seu Código de Condu
ta e Integridade de empregados e administradores.
A mesma lei determina que esse treinamento deve ser,
no mínimo,','{"A": "mensal", "B": "trimestral", "C": "semestral", "D": "anual", "E": "quadrienal"}'::jsonb,'D','A alternativa D é a correta: “anual”. Tema: Ética e compliance (Arquitetura); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Engenheiro Civil','CESGRANRIO','Caixa Econômica Federal',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/145285/cesgranrio-2026-caixa-engenheiro-civil-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 19/02/2026 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/145285/cesgranrio-2026-caixa-engenheiro-civil-gabarito.pdf','superior','Bancária','Nacional' from (values
('Engenharia Civil','Engenharia civil','Um engenheiro está trabalhando em um projeto que en
volve obras de contenção em solo e está estudando dois
tipos de contenção: muros de flexão e estruturas de solo
reforçado. Pesquisando a norma da ABNT que versa so
bre estabilidade de encostas, ele constatou que todas
as estruturas de contenção devem ser projetadas para
suportar, além dos esforços provenientes do solo, uma
sobrecarga acidental mínima, uniformemente distribuída
sobre a superfície do terreno arrimado. Constatou, ainda,
que a utilização de valores inferiores para a sobrecarga
acidental deve ser devidamente justificada pelo engenhei
ro civil geotécnico.
Na norma, o(s) valor(es) indicado(s) referente(s) a essa
sobrecarga acidental mínima, para muros de flexão e para
estruturas de solo reforçado, em kPa, é(são)','{"A": "10, para ambos", "B": "20, para ambos", "C": "10 e 20, respectivamente", "D": "20 e 10, respectivamente", "E": "20 e 30, respectivamente"}'::jsonb,'B','A alternativa B é a correta: “20, para ambos”. Tema: Engenharia civil (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Artes e cultura','Um estagiário está começando a usar o AutoCad e pre
cisa desenhar, em 2D, a partir de um determinado ponto
do desenho, uma linha de 80 unidades com um ângulo de
100o em relação ao eixo x. Como não se lembrava da for
ma correta de inserção dos dados, ele pediu orientações
ao seu supervisor sobre o tipo de coordenadas a usar e a
forma de inserir os dados dessas coordenadas.
Uma das formas que o supervisor pode indicar é utilizar
coordenadas','{"A": "cartesianas e inserir #80##100", "B": "polares absolutas e inserir >80<100", "C": "polares absolutas e inserir @100>80", "D": "polares relativas e inserir #100*80", "E": "polares relativas e inserir @80<100"}'::jsonb,'E','A alternativa E é a correta: “polares relativas e inserir @80<100”. Tema: Artes e cultura (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Gestão de projetos','Dentre outros elementos a serem considerados em um
projeto de fundações, está a análise de interação funda
ção-estrutura. De acordo com a norma de projeto e exe
cução de fundações da ABNT, essa análise deve ser feita
em estruturas nas quais a deformabilidade das fundações
pode influenciar na distribuição de esforços.
Tal análise é obrigatória nos casos em que a(s)','{"A": "relação altura/largura (menor dimensão) é superior a dois.", "B": "relação altura/largura (menor dimensão) é inferior a quatro.", "C": "estruturas têm mais de 30,0 m de altura, medida do térreo até a laje de cobertura do último piso habitável.", "D": "estruturas têm mais de 45,0 m de altura, medida do térreo até a laje de cobertura do último piso habitável.", "E": "carga variável nas estruturas é significativa em rela ção à carga total, tais como silos e reservatórios."}'::jsonb,'E','A alternativa E é a correta: “carga variável nas estruturas é significativa em rela ção à carga total, tais como silos e reservatórios.”. Tema: Gestão de projetos (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Engenharia civil','Considere o fluxo de caixa dos valores das receitas e
das despesas referentes aos serviços executados em
uma obra com duração de 5 meses. As receitas são lan
çadas sempre no dia 8 do mês subsequente ao da me
dição, e as despesas são lançadas sempre no dia 15 de
cada mês. No último mês da obra (mês 5), com exceção
da Medição 4, que tem data certa de lançamento, to
dos os lançamentos pendentes, tanto de receitas como
de despesas, serão lançados no último dia do mês. Os
valores de receitas e de despesas de cada mês são os
seguintes:
• Mês 1 - Pagamento de despesas contratuais no valor
de R$ 30 mil;
• Mês 2 - Recebimento da Medição 1 no valor de
R$ 30 mil e pagamento de despesas contratuais no
valor de R$ 40 mil;
• Mês 3 - Recebimento da Medição 2 no valor de
R$ 20 mil e pagamento de despesas contratuais no
valor de R$ 60 mil;
• Mês 4 - Recebimento da Medição 3 no valor de
R$ 40 mil e pagamento de despesas contratuais no
valor de R$ 20 mil;
• Mês 5 - Recebimento da Medição 4 no valor de
R$ 50 mil, recebimento da Medição 5 no valor de
R$ 60 mil e pagamento do saldo das despesas contratu
ais no valor de R$ 50 mil.
O contratado, a partir dessas informações, constatou que
os valores do saldo financeiro no dia 1 do mês 4 e no
dia 20 do mês 5, em reais, são, respectivamente,','{"A": "negativo de 40 mil e positivo de 20 mil", "B": "negativo de 40 mil e negativo de 60 mil", "C": "negativo de 80 mil e negativo de 10 mil", "D": "negativo de 130 mil e negativo de 150 mil", "E": "positivo de 180 mil e positivo de 290 mil"}'::jsonb,'C','A alternativa C é a correta: “negativo de 80 mil e negativo de 10 mil”. Tema: Engenharia civil (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Engenharia civil','Uma obra de R$ 200 mil, contratada a preços fixos e irre
ajustáveis, tem seu critério de medições e recebimentos
contratualmente definidos, de modo que fique retido 5%
de cada fatura, como forma de garantia, e esse percentu
al será pago 60 dias após a conclusão e a aceitação dos
serviços contratados. Essa obra está prevista para ser
executada em 150 dias corridos, com medições a cada
10 dias, exclusivamente para acompanhamento físico dos
serviços. Cada faturamento corresponde a 20% do total
contratado e é realizado a cada 30 dias. Considere que as
medições comprovaram o avanço físico da obra e que os
faturamentos foram realizados tal como contratado.
Nesse contexto, ao final da décima medição, o valor total
já faturado (descontado da retenção) e o valor total retido,
em reais, correspondem, respectivamente, a','{"A": "38 mil e 6 mil", "B": "40 mil e 2 mil", "C": "40 mil e 6 mil", "D": "114 mil e 2 mil", "E": "114 mil e 6 mil"}'::jsonb,'E','A alternativa E é a correta: “114 mil e 6 mil”. Tema: Engenharia civil (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Química geral','Um engenheiro está começando a estudar sobre avalia
ção de bens, tomando como base as normas da ABNT.
A parte que trata dos procedimentos gerais traz como
exemplos de bens tangíveis e de bens intangíveis, res
pectivamente,','{"A": "mobiliário e aluguel", "B": "instalações e veículos", "C": "imóveis e recursos naturais", "D": "recursos ambientais e patentes", "E": "fundos de comércio e matérias-primas"}'::jsonb,'D','A alternativa D é a correta: “recursos ambientais e patentes”. Tema: Química geral (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
