insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Professor de Letras/Português','Fundatec','Prefeitura Municipal de Getúlio Vargas/RS',2026,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_prova/154435/fundatec-2026-prefeitura-de-getulio-vargas-rs-professor-de-letras-portugues-prova.pdf | Gabarito oficial definitivo (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_gabarito/154435/fundatec-2026-prefeitura-de-getulio-vargas-rs-professor-de-letras-portugues-gabarito.pdf','superior','Educação','Sul' from (values ('Saúde Mental','Saúde mental e atenção psicossocial','De acordo com o art. 2º, parágrafo único, da Lei da Reforma Psiquiátrica, são direitos
da pessoa portadora de transtorno mental, EXCETO:','{"A": "Ter a sua família informada de todas as informações prestadas.", "B": "Receber o maior número de informações a respeito de sua doença e de seu tratamento.", "C": "Ser tratada em ambiente terapêutico pelos meios menos invasivos possíveis.", "D": "Ser protegida contra qualquer forma de abuso e exploração."}'::jsonb,'A','A alternativa A está correta: “Ter a sua família informada de todas as informações prestadas.”. Tema: Saúde mental e atenção psicossocial (Saúde Mental); as demais alternativas não correspondem ao comando do enunciado.'),('Educação','Tecnologias na educação','O Referencial para Desenvolvimento e Uso Responsáveis de Inteligência Artificial na
Educação identifica como oportunidades para o uso da Inteligência Artificial (IA):
I. O apoio à permanência escolar e acadêmica.
II. O apoio ao fortalecimento da formação inicial e continuada de professores.
III. O apoio à personalização do ensino e da aprendizagem.
Quais estão corretas?','{"A": "Apenas I e II.", "B": "Apenas I e III.", "C": "Apenas II e III.", "D": "I, II e III."}'::jsonb,'D','A alternativa D está correta: “I, II e III.”. Tema: Tecnologias na educação (Educação); as demais alternativas não correspondem ao comando do enunciado.'),('Direitos Humanos','Estatuto da Pessoa Idosa','À luz das disposições do Estatuto da Pessoa Idosa acerca da garantia de prioridade,
assinale a alternativa correta.','{"A": "A prioridade assegurada à pessoa idosa compreende atendimento preferencial junto aos órgãos públicos e privados, porém a individualização do atendimento depende da existência de regulamentação específica de cada ente federativo.", "B": "A garantia de prioridade abrange mecanismos voltados à divulgação de informações educativas sobre o envelhecimento, bem como a capacitação de recursos humanos em geriatria e gerontologia.", "C": "A priorização do atendimento da pessoa idosa por sua própria família possui natureza relativa, podendo ser afastada quando inexistirem vínculos familiares afetivos, ainda que haja capacidade econômica para manutenção da sobrevivência da pessoa idosa.", "D": "A prioridade especial assegurada às pessoas maiores de 80 anos possui incidência restrita às políticas públicas de saúde e assistência social, não alcançando serviços privados prestados à população."}'::jsonb,'B','A alternativa B está correta: “A garantia de prioridade abrange mecanismos voltados à divulgação de informações educativas sobre o envelhecimento, bem como a capacitação de recursos humanos em geriatria e geront”. Tema: Estatuto da Pessoa Idosa (Direitos Humanos); as demais alternativas não correspondem ao comando do enunciado.'),('Direitos Humanos','Direitos humanos e inclusão','Com base no Estatuto da Pessoa com Deficiência, em relação ao direito à saúde,
analise as assertivas a seguir:
I. É assegurada atenção integral à saúde da pessoa com deficiência em todos os níveis de
complexidade, por intermédio do SUS, sendo garantido o acesso universal e igualitário.
II. Aos profissionais que prestam assistência à pessoa com deficiência, especialmente em serviços
de habilitação e de reabilitação, deve ser garantida capacitação inicial e continuada.
III. À pessoa com deficiência internada ou em observação é assegurado o direito a acompanhante ou
a atendente pessoal, devendo o órgão ou a instituição de saúde proporcionar condições adequadas
para sua permanência em tempo integral.
Quais estão corretas?','{"A": "Apenas I e II.", "B": "Apenas I e III.", "C": "Apenas II e III.", "D": "I, II e III."}'::jsonb,'D','A alternativa D está correta: “I, II e III.”. Tema: Direitos humanos e inclusão (Direitos Humanos); as demais alternativas não correspondem ao comando do enunciado.'),('Direito Previdenciário','Regime geral de previdência social','Com base na Lei Complementar nº 6.159/2023, que dispõe sobre o Regime Próprio
de Previdência Social dos Servidores Públicos Municipais de Getúlio Vargas – FPS, analise as assertivas
a seguir:
I. A estrutura administrativa do FPS é composta por Conselho Municipal de Previdência, Conselho
Fiscal e Comitê de Investimentos.
II. Os representantes que integrarão os órgãos administrativos terão mandato de 4 anos, sendo
permitida a recondução, desde que atendidos os requisitos previstos na Lei.
III. Os representantes dos órgãos administrativos poderão ser escolhidos entre quaisquer cidadãos
do município, independentemente de vínculo com o serviço público ou capacidade técnica.
Quais estão corretas?','{"A": "Apenas I e II.", "B": "Apenas I e III.", "C": "Apenas II e III.", "D": "I, II e III."}'::jsonb,'A','A alternativa A está correta: “Apenas I e II.”. Tema: Regime geral de previdência social (Direito Previdenciário); as demais alternativas não correspondem ao comando do enunciado.'),('Direito Tributário','Tributos e crédito tributário','Com base no Código Tributário do Município de Getúlio Vargas, analise as assertivas
a seguir e assinale V, se verdadeiras, ou F, se falsas.
( ) A licença para execução de obras é uma taxa pela prestação de serviços.
( ) O IPTU é calculado sobre o valor venal do imóvel.
( ) O prédio e o terreno estão sujeitos à inscrição no cadastro imobiliário, ainda que abrangidos por
imunidade, não incidência, isenção ou qualquer outro benefício fiscal.
A ordem correta de preenchimento dos parênteses, de cima para baixo, é:','{"A": "V – F – V.", "B": "V – V – F.", "C": "F – V – V.", "D": "F – F – F."}'::jsonb,'C','A alternativa C está correta: “F – V – V.”. Tema: Tributos e crédito tributário (Direito Tributário); as demais alternativas não correspondem ao comando do enunciado.'),('Serviço Social','SUAS e assistência social','Considerando os processos de formação de palavras e os processos semânticos de
enriquecimento vocabular, relacione a Coluna 1 à Coluna 2, associando os processos às suas
características, conforme Cunha e Cintra (2013).
Coluna 1
1. Derivação imprópria.
2. Derivação sufixal.
3. Derivação regressiva.
Coluna 2
( ) Consiste na redução da palavra derivante por uma falsa análise de sua estrutura. Tem importância
maior na criação dos substantivos deverbais ou pós-verbais.
( ) É um processo de enriquecimento vocabular pela mudança de classe gramatical da palavra. É um
processo semântico, não morfológico.
( ) Por meio dela, formaram-se, e ainda formam-se, novos substantivos, adjetivos, verbos e, até,
advérbios. Trata-se de um processo morfossintático que emprega afixos nominais, verbais e
adverbiais.
A ordem correta de preenchimento dos parênteses, de cima para baixo, é:','{"A": "3 – 1 – 2.", "B": "1 – 3 – 2.", "C": "1 – 2 – 3.", "D": "2 – 3 – 1."}'::jsonb,'A','A alternativa A está correta: “3 – 1 – 2.”. Tema: SUAS e assistência social (Serviço Social); as demais alternativas não correspondem ao comando do enunciado.'),('Serviço Social','SUAS e assistência social','Leia o texto abaixo e analise as assertivas a seguir a respeito do período nele
sublinhado:
A Nova Literatura Chinesa – Lume
Este livro oferece ao público brasileiro uma entrada privilegiada no vasto universo do imaginário
literário chinês. Em tempos de crescente aproximação entre as duas nações, a arte da palavra reafirma
seu papel na construção de pontes subjetivas. LUME constitui, portanto, um passo importante para
conhecer a China de hoje através de suas histórias, consolidando um intercâmbio cultural que promete
ser fértil e duradouro. Dentre os vários autores, o premiado com o Nobel de Literatura, Mo Yan.
Fonte: Editora Unesp (Disponível em: https://editoraunesp.com.br/catalogo).
I. O período é formado por cinco orações.
II. Em sua construção, identificam-se duas orações reduzidas.
III. A oração principal do período apresenta uma relação de conclusão com o período anterior.
Quais estão corretas?','{"A": "Apenas I e II.", "B": "Apenas I e III.", "C": "Apenas II e III.", "D": "I, II e III."}'::jsonb,'B','A alternativa B está correta: “Apenas I e III.”. Tema: SUAS e assistência social (Serviço Social); as demais alternativas não correspondem ao comando do enunciado.'),('Serviço Social','SUAS e assistência social','Relacione a Coluna 1 à Coluna 2, associando os autores considerados contemporâneos
às informações sobre suas obras e trajetórias.
Coluna 1
1. Rubem Braga.
2. Nelson Rodrigues.
3. Ferreira Gullar.
Coluna 2
( ) Poeta engajado política e socialmente que, por vezes, revela certa tendência panfletária e
eventuais quedas no prosaísmo. É autor de “Poema sujo”, que apresenta interrogações contínuas
do poeta a respeito da permanência e da transitoriedade das coisas.
( ) Um dos grandes cronistas brasileiros, foi aquele que deixou uma obra singular e permanente.
Partindo de fatos triviais do cotidiano, ele conseguiu ultrapassar os limites formais da crônica
(compromisso excessivo com acontecimentos quase sempre corriqueiros e linguagem pouco
elaborada) e alcançou um patamar artístico apreciável.
( ) Renomado autor teatral, conseguiu, na crônica esportiva, capturar outras nuances de uma partida
de futebol, vendo-a como uma metáfora vital de paixões e tragédias que movem a existência
humana. Seus escritos apresentam um estilo personalíssimo, marcado por uma capacidade quase
inesgotável de criar frases de efeito.
A ordem correta de preenchimento dos parênteses, de cima para baixo, é:','{"A": "3 – 1 – 2.", "B": "2 – 3 – 1.", "C": "1 – 3 – 2.", "D": "1 – 2 – 3."}'::jsonb,'A','A alternativa A está correta: “3 – 1 – 2.”. Tema: SUAS e assistência social (Serviço Social); as demais alternativas não correspondem ao comando do enunciado.'),('Direito Administrativo','Agentes públicos e regime jurídico','De acordo com o art. 2º do Plano de Carreira do Magistério do Município de Getúlio
Vargas, o evento salarial previsto no Regime Jurídico Único do município, extensivo a todos os
servidores municipais e calculado de acordo com o tempo de efetivo exercício do cargo,
denomina-se:','{"A": "Anuênio.", "B": "Biênio.", "C": "Triênio.", "D": "Quadriênio."}'::jsonb,'A','A alternativa A está correta: “Anuênio.”. Tema: Agentes públicos e regime jurídico (Direito Administrativo); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;