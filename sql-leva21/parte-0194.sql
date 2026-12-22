insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Bloco 3 - Ambiental, Agrário e Biológicas (tarde)','CESGRANRIO','Concurso Público Nacional Unificado (CNU)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/116224/cesgranrio-2024-cnu-bloco-3-ambiental-agrario-e-biologicas-tarde-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 11/09/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/116224/cesgranrio-2024-cnu-bloco-3-ambiental-agrario-e-biologicas-tarde-gabarito.pdf','superior','Administrativa','Nacional' from (values
('Meio Ambiente','Meio ambiente e sustentabilidade','O Decreto no 9.841/2019 dispõe sobre o Programa Nacio
nal de Zoneamento Agrícola de Risco Climático (ZARC),
a fim de disponibilizar informações de avaliação, quantifi
cação e monitoramento de riscos agroclimáticos à socie
dade. O ZARC é uma ferramenta de análise do risco que
auxilia a tomada de decisão no campo, considerando a
probabilidade de ocorrência de adversidades baseada em
séries históricas de dados climáticos e em características
da cultura e do solo. Atualmente, o ZARC tem adotado
um novo sistema de classificação de solos que deixa de
utilizar o tradicional sistema de solos “Tipo 1”, “Tipo 2” e
“Tipo 3” e passa a adotar uma nova metodologia que defi
ne seis classes de água disponível (AD1, AD2, AD3, AD4,
AD5, AD6). Dessa forma, a água disponível (AD) do solo
é estimada para cada área de produção, a partir da sua
composição textural determinada por análise de solo pa
drão. A estimativa é feita através do uso de uma equação
(função de pseudotransferência), devidamente ajustada
para os distintos solos brasileiros. Calculada a AD, é de
finido o enquadramento em uma classe de AD. No caso
de um cultivo de sequeiro, ao se considerar uma classe
e a profundidade efetiva média do sistema radicular do
cultivar, é possível verificar se a necessidade de água do
cultivar é atendida pela classe de solo.
Buscando avaliar o risco agroclimático do cultivo da soja
no Mato Grosso do Sul, um agrônomo colheu amostras de
um solo, determinou a composição granulométrica e, ao
aplicar os teores percentuais na função de pseudotransfe
rência, obteve um valor de AD de 0,75 mm/cm.
Dessa forma, o agrônomo classificou esse solo como','{"A": "AD1", "B": "AD2", "C": "AD3", "D": "AD4", "E": "AD5"}'::jsonb,'C','A alternativa C é a correta: “AD3”. Tema: Meio ambiente e sustentabilidade (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Meio Ambiente','Meio ambiente e sustentabilidade','A responsabilidade humana na conservação de nosso
habitat tem se tornado cada vez mais importante, evi
denciando a conexão entre a disponibilidade de recursos
naturais, a produção e o consumo de bens e o reaprovei
tamento de materiais como fator essencial para a manu
tenção do aporte de bens e serviços à população ao longo
dos próximos anos. Conceitualmente, do ponto de vista
da gestão ambiental, a conservação é uma estratégia de
senvolvida para o uso e aproveitamento de determinados
ecossistemas, mantendo-os ativos e com capacidade de
recomposição.
Diante disso, os ecossistemas que se enquadram nesse
conceito de conservação são os','{"A": "parques nacionais e os cultivos orgânicos", "B": "parques nacionais e as florestas sob exploração sus tentável", "C": "parques nacionais e as áreas de proteção ambiental", "D": "cultivos orgânicos e as áreas de proteção ambiental", "E": "cultivos orgânicos e as florestas sob exploração sus tentável"}'::jsonb,'E','A alternativa E é a correta: “cultivos orgânicos e as florestas sob exploração sus tentável”. Tema: Meio ambiente e sustentabilidade (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Meio Ambiente','Agropecuária','Considere o trecho abaixo da Embrapa Solos, que carac
teriza o perfil de um determinado solo.
Solos constituídos por material mineral, com horizon
te B. Devido à heterogeneidade do material de origem,
das formas de relevo e das condições climáticas, as
características destes solos variam muito de um local
para outro. São solos fortemente, até imperfeitamente,
drenados, rasos a profundos, de cor bruna ou bruno
-amarelada, e de alta a baixa saturação por bases e
atividade química da fração coloidal.
SIBCS - Sistema Brasileiro de Classificação de Solos: Conceito
e Definição das Classes. Portal da Embrapa. Disponível em:
https://www.embrapa.br/solos/sibcs/conceito-e-definicao-das
-classes. Adaptado.
O perfil de solo caracterizado no trecho acima é o','{"A": "vertissolo", "B": "cambissolo", "C": "planossolo", "D": "luvissolo", "E": "neossolo"}'::jsonb,'B','A alternativa B é a correta: “cambissolo”. Tema: Agropecuária (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Meio Ambiente','Agropecuária','As práticas agropecuárias, caso não sejam realizadas cor
retamente dentro de um manejo conservacionista, podem
levar à degradação dos solos. Nesse sentido, as práticas
conservacionistas visam à prevenção e à recuperação
dos solos agrícolas. Uma das práticas conservacionistas
é a abertura de sulcos construídos em nível, preenchidos
com restos vegetais, com o objetivo de reduzir o esco
amento superficial e a erosão, pois a água da chuva, e
consequente enxurrada, ao encontrar os sulcos, acaba se
infiltrando neles.
Essa prática conservacionista é denominada de','{"A": "mulching vertical", "B": "terraceamento", "C": "cobertura morta", "D": "cultura em faixas", "E": "cultivo em nível"}'::jsonb,'A','A alternativa A é a correta: “mulching vertical”. Tema: Agropecuária (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Bloco 4 - Trabalho e Saúde do Servidor (tarde)','CESGRANRIO','Concurso Público Nacional Unificado (CNU)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/116225/cesgranrio-2024-cnu-bloco-4-trabalho-e-saude-do-servidor-tarde-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 11/09/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/116225/cesgranrio-2024-cnu-bloco-4-trabalho-e-saude-do-servidor-tarde-gabarito.pdf','superior','Administrativa','Nacional' from (values
('Saúde do Trabalhador','Normas Regulamentadoras - NRs','As políticas afirmativas têm como marco no Brasil a Lei
de Cotas, que são reservas de vagas para determinados
segmentos da população, como pessoas negras (pretas
ou pardas), indígenas e pessoas com necessidades es
peciais.
A respeito da legislação para questões étnico-raciais, é
assegurada','{"A": "a reserva de cotas independentemente do número de vagas propostas para o cargo pleiteado no concurso.", "B": "a existência da cota de vagas mesmo sem constar esse número específico de vagas no edital.", "C": "a participação concomitantemente às vagas reserva das e às vagas destinadas à ampla concorrência, de acordo com a sua classificação.", "D": "a transferência da vaga para outro concurso caso essa vaga não seja preenchida por cotista.", "E": "a cota de 15% das vagas oferecidas nos concursos públicos para provimento de cargos efetivos e empre gos públicos."}'::jsonb,'C','A alternativa C é a correta: “a participação concomitantemente às vagas reserva das e às vagas destinadas à ampla concorrência, de acordo com a sua classificação.”. Tema: Normas Regulamentadoras - NRs (Saúde do Trabalhador); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Saúde do Trabalhador','Saúde e segurança do trabalhador','O governo de uma capital brasileira detém o controle de
uma área de vegetação na zona norte da cidade, onde
habitam populações mais periféricas e com acesso re
duzido a opções de lazer. Como parte de um dos seus
compromissos de gestão, o prefeito apresentou um pro
jeto de criação de um parque na área de vegetação, com
a inserção de equipamentos esportivos e infantis de uso
individual e coletivo, o que implicaria supressão de parte
da vegetação.
Nesse contexto, um mecanismo adequado que possibilita
a participação da sociedade local e fomenta o exercício
da cidadania na discussão do projeto apresentado pelo
prefeito é a','{"A": "realização de audiências públicas", "B": "criação de um conselho gestor de parques públicos", "C": "abertura de canal específico na ouvidoria municipal", "D": "promoção de uma conferência temática de meio am biente", "E": "estruturação de um serviço local de informação ao ci dadão"}'::jsonb,'A','A alternativa A é a correta: “realização de audiências públicas”. Tema: Saúde e segurança do trabalhador (Saúde do Trabalhador); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Saúde do Trabalhador','Atendimento e vendas','A Política Nacional de Saúde, expressa na Lei
no 8.080/1990 e suas alterações e atualizações, dispõe
sobre as condições para a promoção, proteção e recu
peração da saúde, a organização e o funcionamento dos
serviços correspondentes e dá outras providências.
São definidos nessa lei os seguintes subsistemas:','{"A": "acompanhamento a mulher nos serviços de saúde; atenção à saúde do idoso.", "B": "atenção à saúde do idoso; atenção à saúde indígena.", "C": "atenção à criança e ao adolescente; atenção à saúde indígena.", "D": "atendimento e internação domiciliar; acompanhamen to a mulher nos serviços de saúde.", "E": "atenção à criança e ao adolescente; atendimento e internação domiciliar."}'::jsonb,'D','A alternativa D é a correta: “atendimento e internação domiciliar; acompanhamen to a mulher nos serviços de saúde.”. Tema: Atendimento e vendas (Saúde do Trabalhador); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Saúde do Trabalhador','Atendimento e vendas','A Lei Brasileira de Inclusão da Pessoa com Deficiência
(PCD) assegura a inclusão no trabalho da PCD em igual
dade de oportunidades com as demais pessoas, nos ter
mos da legislação trabalhista e previdenciária.
No texto da lei, trata-se de uma prerrogativa o(a)','{"A": "atendimento de forma igualitária às PCD, sem distinção com relação a sua inserção no campo de trabalho.", "B": "disponibilização de recursos de tecnologia assistiva, de agente facilitador e de apoio no ambiente de traba lho para a PCD.", "C": "realização de exames periódicos diferenciados e es pecíficos para a PCD, independentemente do cargo.", "D": "definição do posto de trabalho de acordo com a ca pacidade adaptativa da PCD, independentemente de perfil vocacional.", "E": "programação de educação permanente ou continuada específica para a PCD."}'::jsonb,'B','A alternativa B é a correta: “disponibilização de recursos de tecnologia assistiva, de agente facilitador e de apoio no ambiente de traba lho para a PCD.”. Tema: Atendimento e vendas (Saúde do Trabalhador); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Saúde do Trabalhador','Normas Regulamentadoras - NRs','Um trabalhador portuário foi designado para coordenar
grupo que pretende estabelecer o acompanhamento da
execução das regras existentes para proporcionar segu
rança e saúde dos trabalhadores dos portos, notadamen
te nos navios, onde ocorrem muitos acidentes.
Nos termos da Norma Regulamentadora de Segurança
e Saúde no Trabalho Portuário (NR 29), os conveses de
vem possuir aberturas protegidas contra','{"A": "ataque de tubarões", "B": "corrosão por química", "C": "desgaste da maresia", "D": "invasões de piratas", "E": "queda de pessoas"}'::jsonb,'E','A alternativa E é a correta: “queda de pessoas”. Tema: Normas Regulamentadoras - NRs (Saúde do Trabalhador); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Saúde do Trabalhador','Atendimento e vendas','O Transtorno de Estresse Pós-Traumático (TEPT) é uma
morbidade relacionada à exposição direta ou indireta a
eventos traumáticos como morte, lesões ou traumas gra
ves. No âmbito ocupacional, destaca-se a natureza das
tarefas, em especial aquelas desenvolvidas por profissio
nais de emergências, como socorristas em ambulâncias
que prestam atendimento pré-hospitalar, policiais que
combatem o crime, e bombeiros que realizam atividades
de busca e resgate. São características clínicas e/ou di
mensões do TEPT as apresentadas a seguir:','{"A": "duração de 3 semanas; humor deprimido", "B": "esquiva; alterações negativas da cognição", "C": "vulnerabilidade igual em todas as categorias sociais; revivescência", "D": "controle sobre o desenvolvimento das tarefas; labili dade de humor", "E": "modelo demanda-controle com alta demanda de tra balho; redução da excitabilidade"}'::jsonb,'B','A alternativa B é a correta: “esquiva; alterações negativas da cognição”. Tema: Atendimento e vendas (Saúde do Trabalhador); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
