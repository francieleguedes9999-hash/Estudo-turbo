insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista - Arquivologia Digital','CESGRANRIO','BNDES',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/120230/cesgranrio-2024-bndes-analista-arquivologia-digital-manha-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/120230/cesgranrio-2024-bndes-analista-arquivologia-digital-manha-gabarito.pdf','superior','Bancária','Nacional' from (values
('Arquivologia','Ética e compliance','Os princípios fundamentais que regem a organização
dos arquivos [...] estão na base da teoria arquivística e
constituem o marco principal entre a arquivística e as
outras ciências documentais.
BELLOTTO, H. L. Arquivos Permanentes: tratamento documen
tal. Rio de Janeiro: FGV., 2007. p. 88. Adaptado.
Para padronizar a comunicação no universo dos repositó
rios arquivísticos digitais confiáveis, o Conselho Nacional
de Arquivos definiu os conceitos de alguns termos.
Assim, a integridade é definida como a(o)','{"A": "qualidade segundo a qual os arquivos espelham a es trutura, as funções e as atividades da entidade produ tora/acumuladora em suas relações internas e exter nas.", "B": "característica natural, progressiva e orgânica do ar quivo.", "C": "preservação sem dispersão, mutilação, alienação e sem a destruição não autorizada ou adição indevida dos fundos.", "D": "caráter único dos documentos, em função de seu con texto de produção, independentemente da forma, do gênero, tipo ou suporte.", "E": "modo como os arquivos devem ser organizados, obe decendo às competências e às atividades da institui ção ou na pessoa legitimamente responsável por sua produção, acumulação ou guarda dos documentos."}'::jsonb,'C','A alternativa C é a correta: “preservação sem dispersão, mutilação, alienação e sem a destruição não autorizada ou adição indevida dos fundos.”. Tema: Ética e compliance (Arquivologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Arquivologia','Arquivologia e gestão documental','Para efeito de segurança e para que a microfilmagem de
documentos siga a legislação, é obrigatório que essa mi
crofilmagem seja feita','{"A": "em rolo ou em microficha", "B": "em filmes atualizáveis", "C": "com a extração de filme cópia do filme original", "D": "com o mínimo de 90 linhas por milímetro de definição", "E": "em dois filmes originais, armazenados em locais dife rentes"}'::jsonb,'C','A alternativa C é a correta: “com a extração de filme cópia do filme original”. Tema: Arquivologia e gestão documental (Arquivologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Arquivologia','Ética e compliance','A descrição arquivística garante a compreensão ampla do conteúdo de um acervo, possibilitando o conhecimento e a lo
calização dos documentos que o integram.
A descrição de documentos é o processo de','{"A": "análise da documentação de arquivos, visando a estabelecer a sua destinação, de acordo com seus valores compro batórios e informativos.", "B": "guarda de documentos nos seus devidos lugares, em equipamentos que lhes forem próprios e de acordo com um sistema de ordenação previamente estabelecido.", "C": "colocação ou distribuição dos documentos numa sequência alfabética, numérica ou alfanumérica, de acordo com o método de arquivamento previamente adotado.", "D": "síntese de elementos formais e conteúdo textual de unidades de arquivamento, adequando-os ao instrumento de pes quisa que se deseja produzir.", "E": "ordenação estrutural ou funcional dos documentos em fundos, na ordenação das séries dentro dos fundos e de itens documentais dentro das séries."}'::jsonb,'D','A alternativa D é a correta: “síntese de elementos formais e conteúdo textual de unidades de arquivamento, adequando-os ao instrumento de pes quisa que se deseja produzir.”. Tema: Ética e compliance (Arquivologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Arquivologia','Atendimento e vendas','A Infraestrutura de Chaves Públicas Brasileira (ICP-Bra
sil) é uma cadeia hierárquica de confiança que viabiliza a
emissão de certificados digitais para identificação virtual
do cidadão, de empresas e de entidades cliente ou servi
dora de serviços de rede.
A primeira autoridade da cadeia de certificação da
ICP-Brasil é conhecida como a Autoridade Certificadora','{"A": "Fonte", "B": "Origem", "C": "Principal", "D": "Pai", "E": "Raiz"}'::jsonb,'E','A alternativa E é a correta: “Raiz”. Tema: Atendimento e vendas (Arquivologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista - Ciências Contábeis','CESGRANRIO','BNDES',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/120231/cesgranrio-2024-bndes-analista-ciencias-contabeis-manha-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/120231/cesgranrio-2024-bndes-analista-ciencias-contabeis-manha-gabarito.pdf','superior','Bancária','Nacional' from (values
('Contabilidade','Contabilidade geral','Nas instituições financeiras, as receitas e os encargos de
instrumentos financeiros devem ser reconhecidos no re
sultado, no mínimo, por ocasião dos balancetes e balan
ços, pro rata temporis, utilizando-se o método de','{"A": "custo amortizado", "B": "valor justo", "C": "juros nominais", "D": "juros de contraparte", "E": "juros efetivos"}'::jsonb,'E','A alternativa E é a correta: “juros efetivos”. Tema: Contabilidade geral (Contabilidade); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Contabilidade','Produtos e serviços bancários','A classificação da operação de crédito no nível de risco
correspondente é de responsabilidade da instituição de
tentora do crédito e deve ser efetuada com base em cri
térios consistentes e verificáveis, amparada por informa
ções internas e externas, contemplando vários aspectos
com relação ao devedor e seus garantidores.
NÃO faz(em) parte desses aspectos contemplados','{"A": "o fluxo de caixa", "B": "o limite de crédito", "C": "o saldo de investimentos", "D": "o setor de atividade econômica", "E": "as contingências"}'::jsonb,'C','A alternativa C é a correta: “o saldo de investimentos”. Tema: Produtos e serviços bancários (Contabilidade); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista - Comunicação Social','CESGRANRIO','BNDES',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/120233/cesgranrio-2024-bndes-analista-comunicacao-social-manha-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/120233/cesgranrio-2024-bndes-analista-comunicacao-social-manha-gabarito.pdf','superior','Bancária','Nacional' from (values
('Comunicação Social','Meio ambiente e sustentabilidade','Indicadores de sustentabilidade são uma ferramenta criada com o objetivo de medir a sustentabilidade das estratégias de
uma empresa nos níveis social, ambiental e institucional. Os indicadores de sustentabilidade da Organização Internacional
de Padronização (ISO) foram estabelecidos dentro das normas de adesão voluntária, as quais foram projetadas para aju
dar as organizações a operar com sustentabilidade, a aderir às regulamentações ambientais e a melhorar continuamente
os processos. Para estabelecer diretrizes para a avaliação do desempenho ambiental do sistema gerencial, a NBR ISO
14031 usa três tipos de indicadores: os indicadores de desempenho da gestão (IDG), os indicadores de desempenho ope
racional (IDO) e os indicadores de condição ambiental (ICA). Os indicadores de desempenho da gestão (IDG) subdividem
-se em quatro: os relacionados a políticas e programas de gestão; os relacionados à conformidade; os relacionados ao
desempenho financeiro; e os relacionados às relações com a comunidade.
Associe os diferentes indicadores aos seus respectivos tipos, apresentados a seguir:
I - Indicador de desempenho da gestão relacionado à
conformidade.
II - Indicador de desempenho operacional.
III - Indicador de condição ambiental.
local.
S - Número de auditorias realizadas sobre as planeadas.
As associações corretas são:','{"A": "I – P , II – Q , III – R", "B": "I – P , II – R , III – S", "C": "I – Q , II – S , III – P", "D": "I – R , II – S , III – P", "E": "I – S , II – Q , III – R"}'::jsonb,'E','A alternativa E é a correta: “I – S , II – Q , III – R”. Tema: Meio ambiente e sustentabilidade (Comunicação Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Comunicação Social','Normas Regulamentadoras - NRs','Nas pesquisas qualitativas, os tipos de coleta de dados
mais utilizados e tradicionais são presenciais, envolvendo
contato pessoal entre pesquisadores e participantes. Um
dos métodos qualitativos presenciais e pessoais utiliza
técnicas de observação adaptadas da Antropologia So
cial, em que os pesquisadores acompanham as pessoas
em sua rotina.
Esse método é denominado','{"A": "entrevistas pessoais", "B": "entrevista com profundidade", "C": "entrevistas por telefone ou canal de comunicação", "D": "abordagem etnográfica", "E": "discussões em grupo"}'::jsonb,'D','A alternativa D é a correta: “abordagem etnográfica”. Tema: Normas Regulamentadoras - NRs (Comunicação Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Comunicação Social','Comunicação e marketing','Os profissionais de marketing devem conhecer o compor
tamento de compra do consumidor.
Os profissionais dessa área devem ter em mente que','{"A": "os fatores culturais exercem a maior influência no con sumo, já que a cultura é o principal determinante do comportamento e dos desejos de uma pessoa.", "B": "os fatores psicológicos não devem ser levados em consideração para determinar o comportamento do consumidor.", "C": "o comportamento do consumidor não é influenciado por fatores sociais, como a família.", "D": "a ocupação do consumidor não influencia o padrão de consumo, sendo apenas definido por circunstâncias econômicas.", "E": "a idade não é um parâmetro associado a fatores pes soais."}'::jsonb,'A','A alternativa A é a correta: “os fatores culturais exercem a maior influência no con sumo, já que a cultura é o principal determinante do comportamento e dos desejos de uma pessoa.”. Tema: Comunicação e marketing (Comunicação Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Comunicação Social','Comunicação e marketing','A compreensão dos aspectos psicológicos relacionados à
influência das cores é fundamental para uma boa comu
nicação. As cores têm um impacto profundo nas emoções
das pessoas, influenciando a forma como elas experimen
tam ambientes e produtos, além de influenciar o modo
como as mensagens são percebidas e interpretadas.
Para elaborar uma página que transmita leveza e amplie
a superfície do suporte, o assessor de comunicação res
ponsável pelo projeto deve atentar para as seguintes ca
racterísticas:','{"A": "as cores frias e escuras diminuem a sensação de peso e seriam a melhor opção para a página.", "B": "o magenta produziria desequilíbrio e, com isso, criaria movimento, dando a sensação de leveza.", "C": "a cor amarela é perfeita para uma sinalização que vise a limitar o espaço que o circula, já que não se expande.", "D": "as cores claras e quentes seriam as adequadas, pois ampliam a superfície do suporte, diminuindo psicolo gicamente a sensação de peso.", "E": "o ciano, que tem a propriedade de reduzir profundida de e distância, seria a cor ideal para trazer a sensação de leveza à página produzida."}'::jsonb,'D','A alternativa D é a correta: “as cores claras e quentes seriam as adequadas, pois ampliam a superfície do suporte, diminuindo psicolo gicamente a sensação de peso.”. Tema: Comunicação e marketing (Comunicação Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
