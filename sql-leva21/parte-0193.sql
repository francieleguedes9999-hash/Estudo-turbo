insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário Novo - Tecnologia da Informação (Rio Grande do Sul)','CESGRANRIO','Caixa Econômica Federal',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/121041/cesgranrio-2024-caixa-tecnico-bancario-novo-tecnologia-da-informacao-rio-grande-do-sul-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 07/10/2024 (pós-recursos, reaplicação RS)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/121041/cesgranrio-2024-caixa-tecnico-bancario-novo-tecnologia-da-informacao-rio-grande-do-sul-gabarito.pdf','medio','Bancária','Sul' from (values
('Ética no Serviço Público','Licitações - Lei 14.133','A regulamentação do Banco Central do Brasil sobre a política, os procedimentos e os controles internos, visando
à prevenção do sistema financeiro para a prática dos crimes de “lavagem” ou ocultação de bens, direitos e valores, estabelece regras para comunicação de operações
em espécie.
Conforme a Circular Bacen no 3.978/2020, as instituições
financeiras devem comunicar ao Conselho de Controle de
Atividades Financeiras (COAF) a(s)','{"A": "solicitação, por meio eletrônico, de provisionamento de saques em espécie de valor igual ou superior a R$ 20.000,00 por não clientes.", "B": "solicitação, por qualquer meio, de provisionamento de saques em espécie de valor igual ou superior a R$ 30.000,00 por não clientes.", "C": "operações de pagamentos, exclusivamente por meio de cheque, contra pagamento em espécie, de valor igual ou superior a R$ 30.000,00.", "D": "operações de depósito ou aporte em espécie ou saque em espécie de valor igual ou superior a R$ 50.000,00.", "E": "operações de recebimentos, exclusivamente por meio de PIX, contra pagamento em espécie, de valor igual ou superior a R$ 10.000,00."}'::jsonb,'D','A alternativa D é a correta: “operações de depósito ou aporte em espécie ou saque em espécie de valor igual ou superior a R$ 50.000,00.”. Tema: Licitações - Lei 14.133 (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Bloco 1 - Infraestrutura, Exatas e Engenharias (tarde)','CESGRANRIO','Concurso Público Nacional Unificado (CNU)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/116222/cesgranrio-2024-cnu-bloco-1-infraestrutura-exatas-e-engenharia-tarde-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 11/09/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/116222/cesgranrio-2024-cnu-bloco-1-infraestrutura-exatas-e-engenharia-tarde-gabarito.pdf','superior','Administrativa','Nacional' from (values
('Engenharia','Engenharia geral','Um exemplo de instrumento de política urbana classifica
do como instituto jurídico e político é a usucapião especial
de imóvel urbano. A usucapião especial de imóvel urbano
poderá ser invocada como matéria de defesa, valendo a
sentença que a reconhecer como título para registro no
cartório de registro de imóveis.
Considere o caso hipotético a seguir.
W é filho único de Z e há alguns anos mora de aluguel
em um imóvel diferente do local onde seu pai Z habita
va. Z não era proprietário de nenhum imóvel urbano ou
rural e vivia por 8 anos, ininterruptamente e sem oposi
ção, em uma área urbana, de duzentos metros quadra
dos, com edificação urbana simples, que ele utilizava para
sua moradia. Imediatamente após a morte de Z, W abriu
a sucessão e vislumbrou a possibilidade de fazer uso da
usucapião especial de imóvel urbano do local onde seu
pai residia, uma vez que nem Z nem W eram proprietários
de imóvel urbano ou rural e W ainda morava de aluguel.
Nessa situação apresentada, juridicamente W','{"A": "terá direito à usucapião especial de imóvel urbano.", "B": "não terá direito à usucapião, pois Z habitava o imóvel ininterruptamente e sem oposição por menos de 10 anos.", "C": "não terá direito à usucapião, pois o imóvel habitado por Z possui mais de cento e cinquenta metros qua drados.", "D": "não terá direito à usucapião, pois o direito não é ex tensível a herdeiro legítimo.", "E": "não terá direito à usucapião, pois não residia no imó vel de Z por ocasião da abertura da sucessão."}'::jsonb,'E','A alternativa E é a correta: “não terá direito à usucapião, pois não residia no imó vel de Z por ocasião da abertura da sucessão.”. Tema: Engenharia geral (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia','Engenharia geral','O cronograma a seguir representa as cinco etapas do planejamento de uma obra que corresponde a parte de um programa
de governo para atender a uma demanda social.
Nesse planejamento, para efeito do cálculo dos percentuais das etapas mês a mês, os meses são considerados com a
mesma quantidade de dias. As etapas têm distribuição linear nos meses programados, ou seja, o percentual de execução
de cada uma delas é distribuído proporcionalmente ao tempo da etapa. A fim de compatibilizar a execução das etapas com
os recursos disponíveis, a gerência do setor de planejamento solicitou o percentual concluído de cada etapa exatamente
até a metade do mês 3.
Considerando-se as informações fornecidas, o percentual de cada etapa é
ET1
ET2
ET3
ET4
ET5','{"A": "100% 60% 20% -x- -x-", "B": "100% 75% 12,5% 10% -x-", "C": "100% 80% 50% 52,5% 25%", "D": "100% 80% 25% 40% 12,5%", "E": "50% 60% 50% 40% 20%"}'::jsonb,'D','A alternativa D é a correta: “100% 80% 25% 40% 12,5%”. Tema: Engenharia geral (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Bloco 3 - Ambiental, Agrário e Biológicas (tarde)','CESGRANRIO','Concurso Público Nacional Unificado (CNU)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/116224/cesgranrio-2024-cnu-bloco-3-ambiental-agrario-e-biologicas-tarde-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 11/09/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/116224/cesgranrio-2024-cnu-bloco-3-ambiental-agrario-e-biologicas-tarde-gabarito.pdf','superior','Administrativa','Nacional' from (values
('Meio Ambiente','Assistência social - SUAS','O levantamento topográfico consiste na aplicação de mé
todos para determinar as coordenadas topográficas de
pontos, conectando-os com os detalhes do terreno. Isso
visa a representá-los em um plano com uma escala pre
viamente estabelecida, assim como representar suas alti
tudes por meio de curvas de nível, com uma equidistância
também predeterminada, e/ou pontos cotados.
O conjunto de pontos materializados de referências de
nível (RRNN), que proporciona o controle de posição alti
métrica dos levantamentos topográficos e o seu referen
ciamento ao datum (origem) altimétrico do país, é deno
minado apoio','{"A": "topográfico altimétrico", "B": "topográfico planimétrico", "C": "geodésico altimétrico", "D": "geodésico planialtimétrico", "E": "geodésico planimétrico"}'::jsonb,'C','A alternativa C é a correta: “geodésico altimétrico”. Tema: Assistência social - SUAS (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Meio Ambiente','Meio ambiente e sustentabilidade','A gestão dos recursos hídricos deve proporcionar os usos
múltiplos das águas, de forma descentralizada e participa
tiva, contando com a participação do poder público, dos
usuários e das comunidades.
Em situações de escassez de água, o uso prioritário dos
recursos hídricos deve ser para','{"A": "indústria de alimentos e irrigação de áreas agrícolas", "B": "irrigação de áreas agrícolas e dessedentação de ani mais", "C": "consumo humano e dessedentação de animais", "D": "consumo humano e irrigação de áreas agrícolas", "E": "consumo humano e indústria de alimentos"}'::jsonb,'C','A alternativa C é a correta: “consumo humano e dessedentação de animais”. Tema: Meio ambiente e sustentabilidade (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Meio Ambiente','Gestão de projetos','Dois jovens administradores públicos foram designados
para liderar um ambicioso projeto de melhoria dos ser
viços de coleta de resíduos na cidade P. Eles decidiram
aplicar o ciclo Plan-Do-Check-Act (PDCA), com o objetivo
de otimizar os processos de coleta de resíduos e melhorar
a satisfação dos cidadãos.
Considerando-se PDCA, qual é a primeira ação que esses
administradores devem executar para melhorar a gestão
de resíduos dessa cidade?','{"A": "Consultar outros municípios para obter insights.", "B": "Implementar um novo sistema de gestão de resíduos.", "C": "Lançar uma campanha de educação pública.", "D": "Redefinir as rotas de coleta de resíduos.", "E": "Realizar um diagnóstico dos problemas existentes."}'::jsonb,'E','A alternativa E é a correta: “Realizar um diagnóstico dos problemas existentes.”. Tema: Gestão de projetos (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Meio Ambiente','Meio ambiente e sustentabilidade','A avaliação é uma importante etapa do processo de aná
lise e acompanhamento de uma política pública e visa
coletar, analisar e interpretar informações sobre essa po
lítica. Através da avaliação, é possível subsidiar seu pla
nejamento e (re)orientar as tomadas de decisões desde
o seu diagnóstico até os resultados. Ou seja, é um ins
trumento utilizado para o conhecimento da viabilidade de
programas e projetos, para o redirecionamento de seus
objetivos, quando necessário, ou mesmo para a reformu
lação de suas propostas e atividades.
Dessa forma, com relação à avaliação de políticas públi
cas no Brasil, conclui-se que a','{"A": "avaliação formativa se relaciona com a verificação dos resultados obtidos ao fim do processo, ou seja, julga o mérito do programa e comprova os seus resultados finais, avaliando como o programa foi desenvolvido.", "B": "avaliação somativa visa fornecer informações acerca da maneira pela qual se desenvolve a implementação, para aprimorar o funcionamento do programa, verifi cando se as atividades estão se desenvolvendo de acordo com o planejado.", "C": "avaliação não é simplesmente um instrumento de aperfeiçoamento ou de redirecionamento dos progra mas empreendidos pelo governo, mas apresenta-se como uma ferramenta capaz de prestar contas à so ciedade das ações governamentais.", "D": "avaliação de um programa só deve ser realizada quando este apresentar problemas nas etapas ou pro cessos passíveis de aperfeiçoamento ou mesmo de ampliação, estando sujeito à complementaridade ou à renovação.", "E": "avaliação interna é a realizada por atores pertencen tes à instituição gestora do programa, desde que este jam envolvidos na sua execução, e a externa é a reali zada por profissionais que não pertencem à instituição executora do programa."}'::jsonb,'C','A alternativa C é a correta: “avaliação não é simplesmente um instrumento de aperfeiçoamento ou de redirecionamento dos progra mas empreendidos pelo governo, mas apresenta-se como uma ferramenta capaz de prestar contas à so ciedade das ações governam”. Tema: Meio ambiente e sustentabilidade (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Meio Ambiente','Meio ambiente e sustentabilidade','Um gerente enfatizou três critérios, ou requisitos, de qua
lidade fundamentais aos indicadores de desempenho de
sua organização. Para ele, o indicador deve ser:
(i) de fácil entendimento, para que qualquer pessoa seja
capaz de tirar conclusões a partir da análise do indica
dor, garantindo transparência e validade;
(ii) economicamente viável, de modo que os benefícios
decorrentes do indicador sejam maiores que os cus
tos incorridos na medição;
(iii) de fácil identificação no que se refere à origem dos
seus dados, ao seu registro e à sua manutenção, e,
sempre que possível, deve-se transformar os resulta
dos em gráficos para promover um acompanhamento
mais preciso.
Esses três requisitos de qualidade indicam que esse ge
rente considera fundamental que os indicadores de de
sempenho de sua organização respeitem, respectivamen
te, a','{"A": "acessibilidade, a praticidade e a representatividade", "B": "disponibilidade, a rastreabilidade e a acessibilidade", "C": "estabilidade, a representatividade e a simplicidade", "D": "representatividade, a economicidade e a disponibilidade", "E": "simplicidade, a economicidade e a rastreabilidade"}'::jsonb,'E','A alternativa E é a correta: “simplicidade, a economicidade e a rastreabilidade”. Tema: Meio ambiente e sustentabilidade (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Meio Ambiente','Meio ambiente e sustentabilidade','Os Sistemas de Referência Terrestres ou Geodésicos são
utilizados para descrever as posições de objetos na su
perfície da Terra, possibilitando o desenvolvimento dos
cálculos das suas coordenadas. As coordenadas que têm
como referência os Sistemas de Referência Geodésicos
são normalmente apresentadas em três formas: cartesia
nas, geodésicas e planas.
No Sistema de Coordenadas Geodésicas, o ângulo que o
meridiano geodésico passando por um ponto P da super
fície terrestre forma com uma direção, contado do norte
por leste, é o(a)','{"A": "Latitude geodésica", "B": "Longitude geodésica", "C": "Altitude geométrica", "D": "Azimute geodésico", "E": "Desvio da vertical"}'::jsonb,'D','A alternativa D é a correta: “Azimute geodésico”. Tema: Meio ambiente e sustentabilidade (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Meio Ambiente','Meio ambiente e sustentabilidade','As classes de aptidão agrícola dos solos expressam a
aptidão agrícola das terras para um determinado tipo de
utilização, com um nível de manejo definido, dentro do
subgrupo de aptidão. Elas refletem o grau de intensida
de com que as limitações afetam as terras, sendo defini
das em termos de graus, referentes aos fatores limitantes
mais significativos, os quais definem as condições agríco
las das terras.
As terras que apresentam limitações moderadas para
uma produção sustentável em um determinado uso, de
mandando mais insumos para compensar a redução na
produtividade em comparação com terras de qualidade
superior, são de aptidão agrícola de classe','{"A": "muito boa", "B": "boa", "C": "regular", "D": "restrita", "E": "inapta"}'::jsonb,'C','A alternativa C é a correta: “regular”. Tema: Meio ambiente e sustentabilidade (Meio Ambiente); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
