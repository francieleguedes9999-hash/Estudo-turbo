insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Agente da Defesa Civil','FAU','Prefeitura Municipal de Realeza/PR',2026,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_prova/154236/fau-2026-prefeitura-de-realeza-pr-agente-de-defesa-civil-prova.pdf | Gabarito oficial definitivo (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_gabarito/154236/fau-2026-prefeitura-de-realeza-pr-agente-de-defesa-civil-gabarito.pdf','medio','Operacional','Sul' from (values ('Geografia','Geografia do Brasil','Preencha as lacunas com a alternativa CORRETA:
Em novembro de 2025, o estado do Paraná registrou uma série de eventos climáticos
extremos que causaram intensa destruição e mortes. O caso mais severo ocorreu com a
passagem de um tornado que devastou 90% das edificações do município de
_____________. Nas ações de primeira resposta, resgate de vítimas e avaliação das áreas
de risco, destacou-se a atuação integrada de órgãos em nível estadual, como o Sistema de
Tecnologia e Monitoramento Ambiental do Paraná (Simepar) e a Coordenadoria da
_____________. Além disso, para viabilizar o repasse célere de verbas para o socorro e a
reconstrução de moradias e empresas, o Governo do Estado homologou o decreto de
_____________.','{"A": "Rio Bonito do Iguaçu / Defesa Civil / Calamidade pública.", "B": "Prudentópolis / Guarda Municipal / Emergência climática.", "C": "Irati / Polícia Militar / Estado de sítio.", "D": "Pitanga / Polícia Rodoviária Federal / Alerta vermelho.", "E": "Imbituva / Corporação de Bombeiros / Intervenção estadual."}'::jsonb,'A','A alternativa A está correta: “Rio Bonito do Iguaçu / Defesa Civil / Calamidade pública.”. Tema: Geografia do Brasil (Geografia); as demais alternativas não correspondem ao comando do enunciado.'),('Meio Ambiente','Meio ambiente e sustentabilidade','Considerando os conceitos básicos sobre poluição ambiental nos meios aquático,
terrestre e atmosférico, marque a alternativa INCORRETA:','{"A": "Eutrofização é o processo caracterizado pelo aumento excessivo de nutrientes na água, especialmente fosfato e nitrato, levando à multiplicação intensa de algas do fitoplâncton, fenômeno que, em geral, eleva de forma permanente os níveis de oxigênio dissolvido no corpo hídrico.", "B": "O petróleo derramado na água impede a fotossíntese e a troca de gases entre o ar e a água.", "C": "As substâncias não biodegradáveis estão nos processos industriais, nos aparelhos eletrônicos, nas pilhas e até mesmo nos detergentes.", "D": "A poluição do ar ocorre pelo aumento de CO₂ e pela presença de gases poluentes, como CO, SO₂, O₃, NO₂ e hidrocarbonetos liberados por diversas fontes.", "E": "Metais pesados são elementos de alta densidade que, quando acumulados no organismo, podem causar toxicidade e até efeitos cancerígenos."}'::jsonb,'A','A alternativa A está correta: “Eutrofização é o processo caracterizado pelo aumento excessivo de nutrientes na água, especialmente fosfato e nitrato, levando à multiplicação intensa de algas do fitoplâncton, fen”. Tema: Meio ambiente e sustentabilidade (Meio Ambiente); as demais alternativas não correspondem ao comando do enunciado.'),('Agropecuária','Produção agropecuária','A Gripe Aviária (Influenza Aviária) foi um dos temas de destaque no noticiário brasileiro
nos últimos anos. Sobre os impactos e as medidas de controle dessa doença no Brasil,
marque V para VERDADEIRO ou F para FALSO e assinale a alternativa que apresenta a
sequência CORRETA:
( ) Durante os picos de notificação da doença no segundo semestre de 2023 e ao longo
de 2024, o consumo de carne de frango e de ovos cozidos chegou a ser totalmente proibido
no Brasil pelas autoridades, por ser essa a principal forma de transmissão do vírus para
humanos.
( ) Desde a confirmação dos primeiros casos em aves silvestres em maio de 2023, o
cenário gera forte preocupação econômica, uma vez que o Brasil é o maior exportador
mundial de carne de frango e o avanço do vírus para granjas comerciais pode gerar
severas barreiras alfandegárias.
( ) Como medida imediata de contingência instituída ainda em 2023 e com prorrogações
nos anos seguintes, o Ministério da Agricultura e Pecuária proibiu em todo o território
nacional a realização de feiras, exposições e eventos que causassem a aglomeração de
aves.
( ) No final do ano de 2025, o Ministério da Saúde confirmou que o vírus sofreu uma grave
mutação em território nacional, gerando o primeiro surto de transmissão da doença de
humano para humano e forçando o isolamento sanitário de diversas capitais brasileiras.','{"A": "V - F - V - F.", "B": "F - F - V - V.", "C": "V - V - F - F.", "D": "V - F - F - V.", "E": "F - V - V - F."}'::jsonb,'E','A alternativa E está correta: “F - V - V - F.”. Tema: Produção agropecuária (Agropecuária); as demais alternativas não correspondem ao comando do enunciado.'),('Segurança do Trabalho','Normas de segurança do trabalho','Sobre os princípios e objetivos da Segurança do Trabalho, assinale a alternativa
INCORRETA:','{"A": "A legislação em vigor determina que a empresa deve comunicar o acidente de trabalho à Previdência Social até o primeiro dia útil seguinte ao da ocorrência e em caso de morte, de imediato à autoridade competente, sob pena de multa.", "B": "A Comunicação de Acidente de Trabalho (CAT) é um formulário que deve ser preenchido pela empresa para que o acidente seja legalmente reconhecido pelo INSS, permitindo que o trabalhador receba o auxílio-acidente ou outros benefícios gerados pelo acidente.", "C": "Na ausência de comunicação do acidente pela empresa, a formalização poderá ser realizada pelo próprio acidentado, seus dependentes, a entidade sindical competente, o médico assistente ou qualquer autoridade pública, não se aplicando, nesses casos, o prazo previsto para a empresa efetuar a comunicação.", "D": "As doenças do trabalho e as doenças profissionais são desencadeadas por condições inadequadas de trabalho, sendo necessária a comprovação do nexo causal (nexo técnico epidemiológico), que confirma que foram adquiridas exclusivamente em decorrência do trabalho.", "E": "A Comunicação de Acidente de Trabalho deve ser preenchida em todos os casos de acidentes de trabalho (mesmo com menos de 15 dias de afastamento, sem afastamento do trabalho e nos acidentes de trajeto), em todos os casos de doença ocupacional profissional ou do trabalho e em todos os casos de suspeita de doença profissional ou do trabalho."}'::jsonb,'D','A alternativa D está correta: “As doenças do trabalho e as doenças profissionais são desencadeadas por condições inadequadas de trabalho, sendo necessária a comprovação do nexo causal (nexo técnico epidemiológic”. Tema: Normas de segurança do trabalho (Segurança do Trabalho); as demais alternativas não correspondem ao comando do enunciado.'),('Administração Geral','Rotinas administrativas','A emancipação e o desenvolvimento inicial do município de Realeza, localizado na
região Sudoeste do Paraná, estão profundamente ligados ao ciclo de exploração madeireira
que atraiu centenas de famílias para a região em meados do século XX. O crescimento
populacional e o traçado urbano aceleraram-se decisivamente a partir do início da década
de 1960, impulsionados pela instalação de uma grande empresa madeireira. Qual das
alternativas abaixo se refere a essa empresa?','{"A": "Companhia de Terras Norte do Paraná.", "B": "Indústrias Cazaca Ltda.", "C": "Clevelândia Industrial Territorial Ltda.", "D": "Indústrias João José Zattar S/A.", "E": "Colonizadora Pato Branco Ltda."}'::jsonb,'B','A alternativa B está correta: “Indústrias Cazaca Ltda.”. Tema: Rotinas administrativas (Administração Geral); as demais alternativas não correspondem ao comando do enunciado.'),('Administração Geral','Rotinas administrativas','O turismo religioso e os espaços de convivência cultural representam uma parcela
importante da identidade dos municípios do interior paranaense. Em Realeza, um dos
marcos arquitetônicos da cidade é uma edificação religiosa localizada junto à Praça João
Maria Correa. Qual das alternativas abaixo se refere a essa edificação?','{"A": "Santuário Nossa Senhora Aparecida.", "B": "Catedral São João Batista.", "C": "Igreja Matriz Cristo Rei.", "D": "Paróquia Santo Antônio de Pádua.", "E": "Capela São Francisco de Assis."}'::jsonb,'C','A alternativa C está correta: “Igreja Matriz Cristo Rei.”. Tema: Rotinas administrativas (Administração Geral); as demais alternativas não correspondem ao comando do enunciado.'),('Administração Geral','Rotinas administrativas','O triste episódio envolvendo a queda acidental de uma jovem em um cânion no Rio
Grande do Sul chamou a atenção do país para a segurança no turismo de natureza.
Pensando nas características geográficas dessa região e nas medidas de segurança e
resgate em áreas de risco, marque V para VERDADEIRO ou F para FALSO e assinale a
alternativa que apresenta a sequência CORRETA:
( ) Regiões turísticas com cânions, que incluem locais famosos como o Itaimbezinho e o
Fortaleza, apresentam escarpas verticais que potencializam o risco de quedas e a
complexidade dos respectivos resgates.
( ) O resgate de vítimas em locais profundos e com paredões de pedra exige o trabalho
de equipes especializadas, como o Corpo de Bombeiros, muitas vezes utilizando
helicópteros e equipamentos de corda (rapel).
( ) Para não estragar a beleza da paisagem natural, a legislação brasileira de turismo
proíbe que os parques instalem cercas, cordões de isolamento ou placas de perigo nas
beiradas dos cânions.
( ) A comunicação rápida em situações de emergência nessas áreas remotas é garantida
pela Política Nacional de Emergências, que garante que toda a extensão das trilhas e
mirantes dos Parques Nacionais possui cobertura contínua de sinal de internet e telefonia
celular.','{"A": "V - V - F - F.", "B": "F - V - V - F.", "C": "V - F - V - F.", "D": "F - F - V - V.", "E": "V - V - V - V."}'::jsonb,'A','A alternativa A está correta: “V - V - F - F.”. Tema: Rotinas administrativas (Administração Geral); as demais alternativas não correspondem ao comando do enunciado.'),('Administração Geral','Rotinas administrativas','O setor de aviação civil brasileiro enfrentou significativos desafios econômicos e
estruturais nos últimos anos. O noticiário nacional destacou o fechamento repentino de
operações, intensas negociações para reestruturação de dívidas bilionárias e pedidos de
recuperação judicial, episódios que afetaram fortemente a oferta de voos e o mercado
interno. Considerando as empresas de aviação que atuam ou atuaram no país, quais das
opções abaixo representam companhias aéreas brasileiras que estiveram no centro dessas
recentes crises financeiras, passando por processos de recuperação judicial, renegociação
de passivos ou suspensão de operações? Analise as assertivas e assinale a alternativa
CORRETA:
I - Gol Linhas Aéreas.
II - Azul Linhas Aéreas.
III - Itapemirim Transportes Aéreos.
IV - Delta Airlines.','{"A": "Apenas I e II estão corretas.", "B": "Apenas III e IV estão corretas.", "C": "Apenas I, II e III estão corretas.", "D": "Apenas I, III e IV estão corretas.", "E": "Todas estão corretas."}'::jsonb,'C','A alternativa C está correta: “Apenas I, II e III estão corretas.”. Tema: Rotinas administrativas (Administração Geral); as demais alternativas não correspondem ao comando do enunciado.'),('Administração Geral','Rotinas administrativas','A respeito das noções de gerenciamento de desastres naturais, assinale a alternativa
INCORRETA:','{"A": "A preparação representa uma segunda fase da administração do desastre, e reúne o conjunto de ações que visam melhorar a capacidade da comunidade frente aos desastres (incluindo indivíduos, organizações governamentais e organizações não-governamentais) para atuar no caso da ocorrência deste.", "B": "A resposta representa mais uma fase da administração do desastre e envolve o conjunto de ações que visam socorrer e auxiliar as pessoas atingidas, reduzir os danos e prejuízos e garantir o funcionamento dos sistemas essenciais da comunidade.", "C": "A prevenção representa a primeira fase da administração de um desastre e engloba o conjunto de ações que visam a evitar que o desastre aconteça ou diminuir a intensidade de suas consequências.", "D": "A organização em fases da gestão de desastres corresponde a uma divisão estritamente sequencial e operacional, na qual cada etapa ocorre de forma isolada e sem sobreposição ou retroalimentação entre si.", "E": "A reconstrução é a última fase da administração do desastre e abrange o conjunto de ações destinadas a reconstruir a comunidade atingida, propiciando o seu retorno à condição de normalidade."}'::jsonb,'D','A alternativa D está correta: “A organização em fases da gestão de desastres corresponde a uma divisão estritamente sequencial e operacional, na qual cada etapa ocorre de forma isolada e sem sobreposição ou retr”. Tema: Rotinas administrativas (Administração Geral); as demais alternativas não correspondem ao comando do enunciado.'),('Matemática','Porcentagem','Uma comunidade foi atingida por fortes chuvas que causaram uma enchente e a
quantidade de domicílios desta comunidade é de 680 casas, das quais 374 foram atingidas
diretamente pela enchente. De acordo com estes dados, o percentual de casas atingidas
corresponde a:','{"A": "48%.", "B": "52%.", "C": "55%.", "D": "58%.", "E": "59%."}'::jsonb,'C','A alternativa C está correta: “55%.”. Tema: Porcentagem (Matemática); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;