insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Fiscal — Técnico em Telecomunicações','Fundatec','Conselho Regional dos Técnicos Industriais do Rio Grande do Sul (CRT/RS)',2026,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_prova/150408/fundatec-2026-crt-rs-tecnico-fiscal-tecnico-em-telecomunicacoes-prova.pdf | Gabarito oficial definitivo (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_gabarito/150408/fundatec-2026-crt-rs-tecnico-fiscal-tecnico-em-telecomunicacoes-gabarito.pdf','medio','Fiscal','Sul' from (values ('Informática','Telecomunicações e redes','As telecomunicações constituem o conjunto de tecnologias e métodos que permitem
a transmissão de informações à distância, seja por meio de fios, fibras ópticas ou ondas
eletromagnéticas (sem fio). Sobre os sistemas de telecomunicação, transmissão e recepção de sinais,
assinale a alternativa INCORRETA.','{"A": "A modulação é o processo de codificar as informações de uma fonte de dados de forma que possam ser transmitidas de maneira eficiente através de um canal de comunicação.", "B": "Em sistemas de recepção, a sensibilidade refere-se à capacidade do receptor de captar sinais fracos e ainda assim conseguir extrair a informação original com qualidade aceitável.", "C": "O ruído branco é um tipo de interferência que possui densidade espectral de potência constante, afetando de forma uniforme todas as frequências do sistema.", "D": "No processo de recepção super-heteródino, a conversão de frequência para uma frequência intermediária visa facilitar a seletividade e a amplificação do sinal.", "E": "A largura de banda de um canal de comunicação é inversamente proporcional à taxa máxima de transmissão de dados permitida por esse canal."}'::jsonb,'E','A alternativa E está correta: “A largura de banda de um canal de comunicação é inversamente proporcional à taxa máxima de transmissão de dados permitida por esse canal.”. Tema: Telecomunicações e redes (Informática); as demais alternativas não correspondem ao comando do enunciado.'),('Informática','Telecomunicações e redes','A fibra óptica revolucionou o setor ao utilizar a luz como portadora de informação.
Por ser composta por material dielétrico (vidro ou plástico), ela oferece uma largura de banda
virtualmente ilimitada. Sobre sistemas de transmissão por fibra óptica, rádio e micro-ondas, analise
as assertivas a seguir:
I. A fibra óptica é imune a interferências eletromagnéticas (EMI), o que a torna ideal para ambientes
industriais com alta presença de motores e geradores.
II. Em sistemas de rádio e micro-ondas, a zona de Fresnel deve estar livre de obstáculos para garantir
que não haja atenuação significativa ou desvanecimento do sinal.
III. As fibras ópticas monomodo são preferencialmente utilizadas em curtas distâncias, como redes
locais (LANs), devido ao seu baixo custo de transceptores.
IV. O sistema de micro-ondas terrestre exige visada direta (Line-of-Sight) entre as antenas
transmissora e receptora.
V. A propagação por ondas de superfície é a principal forma de transmissão utilizada em links de
micro-ondas de alta capacidade.
VI. A atenuação em fibras ópticas independe do comprimento de onda da luz utilizada, sendo
constante em todo o espectro infravermelho.
Quais estão corretas?','{"A": "Apenas I e III.", "B": "Apenas I, II e IV.", "C": "Apenas I, II e VI.", "D": "Apenas II, IV e V.", "E": "Apenas III, IV e V."}'::jsonb,'B','A alternativa B está correta: “Apenas I, II e IV.”. Tema: Telecomunicações e redes (Informática); as demais alternativas não correspondem ao comando do enunciado.'),('Direitos Humanos','Direitos humanos e inclusão','No âmbito das políticas públicas de proteção e promoção dos direitos humanos no
Brasil, existe um serviço de utilidade pública que funciona ininterruptamente, destinado ao
recebimento, à análise e ao encaminhamento de denúncias relacionadas a violações de direitos,
especialmente envolvendo populações em situação de vulnerabilidade. Esse serviço pode ser acionado
gratuitamente por telefone em todo o território nacional. Assinale a alternativa que identifica
corretamente esse serviço.','{"A": "Disque 100.", "B": "Disque 156.", "C": "Disque 190.", "D": "Disque 192.", "E": "Disque 290."}'::jsonb,'A','A alternativa A está correta: “Disque 100.”. Tema: Direitos humanos e inclusão (Direitos Humanos); as demais alternativas não correspondem ao comando do enunciado.'),('Direitos Humanos','Lei Maria da Penha','De acordo com a Lei Maria da Penha, analise as afirmações abaixo:
1. No atendimento à mulher em situação de violência doméstica e familiar, a autoridade policial
deverá, entre outras providências, encaminhar a ofendida ao hospital ou posto de saúde e ao
Instituto Médico Legal.
2. As medidas protetivas de urgência poderão ser concedidas de imediato pelo juiz, a requerimento
do Ministério Público ou a pedido da ofendida, independentemente de audiência das partes e de
manifestação do Ministério Público, devendo este ser prontamente comunicado.
3. Entre as medidas protetivas de urgência que podem ser aplicadas ao agressor inclui-se a suspensão
da posse ou a restrição do porte de armas, com comunicação ao órgão competente.
4. Poderá o juiz, quando necessário, sem prejuízo de outras medidas, encaminhar a ofendida e seus
dependentes a programa oficial ou comunitário de proteção ou de atendimento.
5. A pena por descumprir decisão judicial que defere medidas protetivas de urgência previstas na Lei
Maria da Penha é de prestação de serviços à comunidade.
O resultado da somatória dos números correspondentes às afirmações corretas é:','{"A": "06.", "B": "10.", "C": "12.", "D": "13.", "E": "15."}'::jsonb,'B','A alternativa B está correta: “10.”. Tema: Lei Maria da Penha (Direitos Humanos); as demais alternativas não correspondem ao comando do enunciado.'),('Serviço Social','SUAS e assistência social','A Lei nº 12.288/2010 instituiu o Estatuto da Igualdade Racial, destinado a garantir à
população negra a efetivação da igualdade de oportunidades, a defesa dos direitos étnicos individuais,
coletivos e difusos e o combate à discriminação e às demais formas de intolerância étnica. Com base
na referida Lei, analise as assertivas a seguir:
I. Aos remanescentes das comunidades de quilombos que estejam ocupando suas terras, é
reconhecida a propriedade definitiva, devendo o Estado emitir-lhes os títulos respectivos.
II. Discriminação racial, ou étnico-racial, é toda situação injustificada de diferenciação de acesso e
fruição de bens, serviços e oportunidades, nas esferas pública e privada, em virtude de raça, cor,
descendência ou origem nacional ou étnica.
III. A implementação de políticas voltadas para a inclusão da população negra no mercado de trabalho
será de responsabilidade das empresas contratantes, sejam elas públicas ou privadas.
Quais estão corretas?','{"A": "Apenas I.", "B": "Apenas II.", "C": "Apenas III.", "D": "Apenas II e III.", "E": "I, II e III."}'::jsonb,'A','A alternativa A está correta: “Apenas I.”. Tema: SUAS e assistência social (Serviço Social); as demais alternativas não correspondem ao comando do enunciado.'),('Serviço Social','SUAS e assistência social','A infraestrutura das telecomunicações modernas é essencialmente digital, baseada
no processamento de sinais binários que representam voz, vídeo e dados. No coração dessa
tecnologia, as portas lógicas (como AND, OR, NOT, XOR e suas derivações) atuam como os elementos
fundamentais para a tomada de decisão em circuitos integrados de alta velocidade. Sobre os
fundamentos das portas lógicas da eletrônica digital aplicadas às telecomunicações, assinale a
alternativa INCORRETA.','{"A": "A porta lógica NAND é considerada uma “porta universal”, pois através da combinação de múltiplas portas desse tipo é possível implementar qualquer outra função lógica, como AND, OR e NOT.", "B": "Em sistemas de detecção de erros, a porta XOR (OU Exclusivo) é fundamental, pois sua saída será nível lógico 1 somente quando suas duas entradas forem diferentes entre si.", "C": "Uma porta OR (OU) de duas entradas resultará em nível lógico 0 em sua saída se, e somente se, ambas as entradas estiverem em nível lógico 0.", "D": "A porta lógica NOR funciona como uma inversora da função AND; ou seja, sua saída será 0 apenas quando todas as entradas forem 1.", "E": "Circuitos de controle de fluxo de dados em multiplexadores utilizam portas lógicas para selecionar qual canal de entrada será direcionado à saída com base em sinais de seleção. 06 – TÉCNICO FISCAL – TÉCNICO EM TELECOMUNICAÇÕES"}'::jsonb,'D','A alternativa D está correta: “A porta lógica NOR funciona como uma inversora da função AND; ou seja, sua saída será 0 apenas quando todas as entradas forem 1.”. Tema: SUAS e assistência social (Serviço Social); as demais alternativas não correspondem ao comando do enunciado.'),('Direito Administrativo','Improbidade administrativa','Para a responsabilização do agente pelas condutas definidas na Lei nº 8.429/1992
como atos de improbidade administrativa, seu agir deve ser:','{"A": "Culposo.", "B": "Negligente.", "C": "Doloso.", "D": "Imprudente.", "E": "Fortuito."}'::jsonb,'C','A alternativa C está correta: “Doloso.”. Tema: Improbidade administrativa (Direito Administrativo); as demais alternativas não correspondem ao comando do enunciado.'),('Direito Constitucional','Direitos e garantias fundamentais','Sobre os princípios fundamentais da Constituição Federal de 1988, analise as
perguntas abaixo:
 Qual é um dos fundamentos da República Federativa do Brasil?
 A República Federativa do Brasil rege-se, em suas relações internacionais, pelo princípio da
prevalência dos direitos humanos?
 Os Poderes da União – o Legislativo, o Executivo e o Judiciário – são dependentes e harmônicos
entre si?
 A República Federativa do Brasil tem como objetivo construir uma sociedade livre, justa e solidária?
Assinale a alternativa que indica, correta e respectivamente, as respostas para as perguntas acima.','{"A": "Soberania – Sim – Não – Não.", "B": "Cidadania – Sim – Sim – Sim.", "C": "Dignidade da pessoa humana – Não – Sim – Sim.", "D": "Pluralismo político – Não – Sim – Não.", "E": "Valores sociais do trabalho e da livre iniciativa – Sim – Não – Sim."}'::jsonb,'E','A alternativa E está correta: “Valores sociais do trabalho e da livre iniciativa – Sim – Não – Sim.”. Tema: Direitos e garantias fundamentais (Direito Constitucional); as demais alternativas não correspondem ao comando do enunciado.'),('Direito Constitucional','Direitos e garantias fundamentais','Nos termos dispostos pela Constituição Federal de 1988, analise as assertivas abaixo
sobre a ordem social e seus princípios e disposições e assinale V, se verdadeiras, ou F, se falsas.
( ) A ordem social tem como base o primado do trabalho e como objetivo o bem-estar e a justiça
sociais.
( ) As ações e serviços públicos de saúde integram uma rede regionalizada e hierarquizada e
constituem um sistema único, organizado de acordo com as seguintes diretrizes: centralização
federal, atendimento integral e participação da comunidade.
( ) A educação será promovida e incentivada com a colaboração da sociedade, visando ao pleno
desenvolvimento da pessoa, seu preparo para o exercício da cidadania e sua qualificação para o
trabalho.
( ) A previdência social atenderá, nos termos da lei, entre outras, a cobertura dos eventos de doença,
invalidez, morte e idade avançada.
A ordem correta de preenchimento dos parênteses, de cima para baixo, é:','{"A": "V – F – V – V.", "B": "V – V – F – F.", "C": "F – V – V – F.", "D": "V – F – F – V.", "E": "F – F – V – V."}'::jsonb,'A','A alternativa A está correta: “V – F – V – V.”. Tema: Direitos e garantias fundamentais (Direito Constitucional); as demais alternativas não correspondem ao comando do enunciado.'),('Direito Constitucional','Direitos e garantias fundamentais','A Constituição Federal de 1988, em seu artigo 8º, prevê que é livre a associação
profissional ou sindical. Sobre o tema, analise as assertivas abaixo:
I. A lei não poderá exigir autorização do Estado para a fundação de sindicato, ressalvado o registro
no órgão competente, vedadas ao Poder Público a interferência e a intervenção na organização
sindical.
II. É facultativa a participação dos sindicatos nas negociações coletivas de trabalho.
III. O aposentado filiado tem direito a votar, porém não pode ser votado nas organizações sindicais.
IV. Ninguém será obrigado a filiar-se ou a manter-se filiado a sindicato.
Quais estão corretas?','{"A": "Apenas I.", "B": "Apenas I e II.", "C": "Apenas I e IV.", "D": "Apenas II e III.", "E": "Apenas III e IV."}'::jsonb,'C','A alternativa C está correta: “Apenas I e IV.”. Tema: Direitos e garantias fundamentais (Direito Constitucional); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;