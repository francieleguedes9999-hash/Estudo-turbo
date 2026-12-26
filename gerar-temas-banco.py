#!/usr/bin/env python3
"""Gera temas-banco.js: 500 temas de redação + 500 de estudo de caso,
todos com textos motivadores. Banco guardado no app (carregado sob
demanda) para entregar tema mesmo se a IA estiver sem limite/falhar.
Primeiro usa o que já tem guardado; só depois a IA entra."""
import json

# (assunto, tipo, contexto para o texto motivador 1)
REDACAO_BASE = [
 ("a desinformação nas redes sociais","ambos","Notícias falsas circulam em aplicativos de mensagem e redes sociais, influenciando eleições, saúde pública e a confiança nas instituições."),
 ("o uso excessivo do celular por crianças e adolescentes","enem","O tempo de tela cresce entre jovens e levanta debates sobre atenção, sono, rendimento escolar e convivência familiar."),
 ("a evasão escolar no ensino médio","enem","Muitos estudantes abandonam a escola para trabalhar ou por falta de perspectiva, o que compromete renda e oportunidades futuras."),
 ("a valorização dos professores da educação básica","ambos","Salários baixos, turmas cheias e falta de estrutura afastam bons profissionais da sala de aula."),
 ("o acesso à internet de qualidade nas áreas rurais","ambos","Sem conexão estável, moradores do campo têm dificuldade para estudar, vender produtos e acessar serviços públicos digitais."),
 ("a inclusão de pessoas com deficiência no mercado de trabalho","ambos","A lei reserva vagas, mas barreiras físicas, comunicacionais e preconceito ainda limitam a contratação e a permanência."),
 ("o envelhecimento da população brasileira","ambos","Com mais idosos, crescem as demandas por saúde, previdência, acessibilidade e combate ao abandono familiar."),
 ("a violência contra a mulher","ambos","Agressões físicas, psicológicas e patrimoniais persistem, e muitas vítimas enfrentam medo e dependência financeira para denunciar."),
 ("o racismo estrutural no Brasil","ambos","Desigualdades históricas aparecem em renda, escolaridade, moradia e abordagem policial, mesmo após a abolição da escravatura."),
 ("a preservação da Amazônia","ambos","Desmatamento, garimpo e queimadas ameaçam a floresta que regula chuvas e abriga enorme biodiversidade."),
 ("as mudanças climáticas e os eventos extremos","ambos","Enchentes, secas e ondas de calor mais intensas atingem sobretudo quem mora em áreas de risco."),
 ("a crise hídrica e o desperdício de água","ambos","Vazamentos, uso irracional e poluição reduzem a água disponível mesmo em um país com grandes bacias hidrográficas."),
 ("a gestão de resíduos sólidos nas cidades","ambos","Lixões, coleta irregular e pouco reciclagem geram doença, poluição e desperdício de materiais reaproveitáveis."),
 ("a mobilidade urbana nas grandes cidades","ambos","Congestionamentos, transporte público precário e calçadas ruins consomem tempo e saúde de quem se desloca todos os dias."),
 ("o déficit habitacional brasileiro","ambos","Milhões de famílias vivem em moradias precárias ou pagam aluguel que compromete a maior parte da renda."),
 ("a segurança alimentar e a fome","ambos","Mesmo produzindo muitos alimentos, o país convive com famílias sem acesso regular a comida suficiente e nutritiva."),
 ("o acesso à saúde pública de qualidade","ambos","Filas, falta de profissionais e distância dos serviços fazem o direito à saúde depender do lugar onde a pessoa mora."),
 ("a saúde mental dos jovens","enem","Ansiedade, depressão e pressão por desempenho afetam estudantes, enquanto o atendimento psicológico ainda é escasso."),
 ("o sedentarismo e as doenças crônicas","ambos","Pouca atividade física e alimentação ultraprocessada aumentam diabetes, hipertensão e gastos do sistema de saúde."),
 ("a vacinação e a confiança na ciência","ambos","Queda na cobertura vacinal faz doenças controladas voltarem, alimentada por boatos e desinformação."),
 ("a automação e o futuro do trabalho","ambos","Robôs e inteligência artificial substituem tarefas repetitivas e exigem novas qualificações dos trabalhadores."),
 ("a inteligência artificial na educação","ambos","Ferramentas de IA ajudam a estudar, mas também levantam dúvidas sobre cola, autoria e pensamento crítico."),
 ("a proteção de dados pessoais na internet","ambos","Empresas coletam informações de navegação e consumo; vazamentos expõem cidadãos a golpes e discriminação."),
 ("os golpes digitais contra idosos","ambos","Criminosos usam ligações e mensagens falsas para roubar senhas e economias de pessoas mais velhas."),
 ("o empreendedorismo como saída do desemprego","ambos","Abrir o próprio negócio atrai quem não encontra emprego formal, mas crédito caro e burocracia dificultam a sobrevivência da empresa."),
 ("a informalidade no mercado de trabalho","ambos","Trabalhadores sem carteira assinada ficam sem previdência, férias e proteção em caso de doença ou acidente."),
 ("a desigualdade de renda no Brasil","ambos","A concentração de renda limita acesso a educação, saúde e moradia e reduz a mobilidade social."),
 ("a reforma tributária e a justiça fiscal","concurso","O sistema atual cobra proporcionalmente mais de quem ganha menos, por pesar sobre o consumo."),
 ("o combate à corrupção na administração pública","concurso","Desvios de recursos reduzem verbas de escolas e hospitais e abalam a confiança do cidadão no Estado."),
 ("a transparência e o controle social dos gastos públicos","concurso","Portais de transparência existem, mas dados difíceis de entender afastam o cidadão da fiscalização."),
 ("a eficiência do serviço público","concurso","Burocracia, sistemas antigos e falta de planejamento fazem o cidadão esperar meses por serviços simples."),
 ("a digitalização dos serviços públicos","concurso","Atendimento pela internet agiliza, mas pode excluir quem não tem celular, conexão ou letramento digital."),
 ("a valorização do servidor público","concurso","Carreiras sem reajuste e sem capacitação perdem profissionais qualificados para a iniciativa privada."),
 ("a meritocracia nos concursos públicos","concurso","Concursos selecionam por prova, mas candidatos com mais recursos para cursos e tempo de estudo largam na frente."),
 ("a educação financeira da população","ambos","Endividamento com cartão e empréstimos mostra a falta de planejamento e de conhecimento sobre juros."),
 ("o endividamento das famílias brasileiras","ambos","Contas atrasadas e nome negativado limitam crédito, moradia e até oportunidades de emprego."),
 ("a leitura como formação do cidadão","enem","Quem lê pouco tem mais dificuldade de interpretar textos, argumentar e participar da vida pública."),
 ("a valorização da cultura popular brasileira","ambos","Festas, músicas e saberes regionais correm risco de desaparecer diante da cultura de massa globalizada."),
 ("a preservação do patrimônio histórico","ambos","Prédios e centros históricos degradados apagam a memória das cidades e afastam o turismo cultural."),
 ("o esporte como inclusão social","ambos","Projetos esportivos em periferias afastam jovens da violência e ensinam disciplina e trabalho em equipe."),
 ("a violência urbana e a sensação de insegurança","ambos","Assaltos e homicídios mudam rotinas, fecham comércios mais cedo e geram medo constante nas cidades."),
 ("o sistema prisional brasileiro","ambos","Superlotação, falta de estudo e trabalho nas prisões dificultam a ressocialização de quem cumpre pena."),
 ("a maioridade penal e a juventude","ambos","Debates sobre reduzir a maioridade penal opõem punição mais dura e investimento em educação e prevenção."),
 ("o acesso à justiça para pessoas pobres","ambos","Custas, distância e falta de defensores públicos fazem direitos existirem só no papel para muitos."),
 ("a liberdade de expressão e seus limites","ambos","Discursos de ódio e mentiras eleitorais testam até onde vai o direito de falar sem ferir outros direitos."),
 ("a polarização política nas redes sociais","ambos","Bolhas de opinião transformam adversários em inimigos e dificultam acordos sobre problemas comuns."),
 ("a participação dos jovens na política","enem","Muitos jovens votam, mas poucos ocupam cargos ou participam de conselhos e partidos."),
 ("a representatividade das mulheres na política","ambos","Mulheres são maioria do eleitorado, mas minoria nos cargos eletivos e de comando."),
 ("a representatividade negra nos espaços de poder","ambos","Pessoas negras ocupam poucos cargos de chefia em empresas, tribunais e governos."),
 ("os direitos dos povos indígenas","ambos","Demarcação de terras, saúde e educação diferenciada são reivindicações históricas dos povos originários."),
 ("a preservação das línguas indígenas","ambos","Línguas originárias desaparecem quando morrem os mais velhos e a escola não as ensina."),
 ("a agricultura familiar e a produção de alimentos","ambos","Pequenos agricultores produzem grande parte da comida consumida, mas enfrentam crédito difícil e atravessadores."),
 ("o uso de agrotóxicos na agricultura","ambos","Defensivos aumentam a produção, mas podem contaminar água, solo e a saúde de trabalhadores e consumidores."),
 ("a energia renovável no Brasil","ambos","Sol, vento e água podem gerar energia limpa, mas exigem investimento e rede de transmissão."),
 ("a dependência de combustíveis fósseis","ambos","Petróleo e gás movem transportes e indústria, mas poluem e expõem o país a preços internacionais."),
 ("o saneamento básico nas periferias","ambos","Falta de esgoto tratado adoece crianças e contamina rios em bairros inteiros."),
 ("a qualidade da água potável","ambos","Nem toda água que chega à torneira é tratada adequadamente, e comunidades inteiras dependem de poços e rios."),
 ("o transporte público como direito","ambos","Tarifas altas e veículos lotados fazem o deslocamento pesar no orçamento de quem ganha menos."),
 ("a acessibilidade nas cidades","ambos","Calçadas quebradas, ônibus sem elevador e prédios sem rampa excluem pessoas com deficiência da vida urbana."),
 ("o trabalho infantil","ambos","Crianças trabalhando perdem escola, brincadeira e saúde, perpetuando o ciclo da pobreza."),
 ("a gravidez na adolescência","enem","Gravidez precoce interrompe estudos e projetos de vida, sobretudo de meninas pobres."),
 ("a educação sexual nas escolas","enem","Informação adequada previne gravidez e doenças, mas o tema gera resistência de parte das famílias."),
 ("o bullying e o cyberbullying escolar","enem","Humilhações presenciais e virtuais afetam aprendizagem e podem levar a quadros graves de sofrimento."),
 ("a evasão universitária","ambos","Estudantes abandonam a graduação por custo de transporte, alimentação e necessidade de trabalhar."),
 ("as cotas nas universidades públicas","ambos","Reservas de vagas ampliam o acesso de negros, indígenas e alunos de escola pública ao ensino superior."),
 ("a formação técnica e profissionalizante","ambos","Cursos técnicos preparam para o emprego, mas ainda são vistos como opção menor que a graduação."),
 ("o ensino a distância e sua qualidade","ambos","Aulas online ampliam o acesso, mas exigem disciplina, conexão e tutoria para não virar diploma sem aprendizagem."),
 ("a pesquisa científica brasileira","ambos","Cortes de verbas e bolsas baixas fazem pesquisadores deixarem o país em busca de condições de trabalho."),
 ("a fuga de cérebros do Brasil","ambos","Profissionais altamente qualificados emigram, levando conhecimento financiado pela sociedade brasileira."),
 ("a inovação nas pequenas empresas","concurso","Pequenos negócios que inovam vendem mais e empregam, mas esbarram em crédito e falta de orientação."),
 ("a economia criativa e a cultura digital","ambos","Vídeos, jogos, música e design geram renda para criadores, mas com pouca proteção trabalhista."),
 ("o trabalho por aplicativos","ambos","Entregadores e motoristas de aplicativo têm autonomia, mas sem férias, previdência ou salário garantido."),
 ("a jornada de trabalho e a qualidade de vida","ambos","Jornadas longas e deslocamentos demorados roubam tempo de família, estudo e descanso."),
 ("o home office e as novas relações de trabalho","ambos","Trabalhar de casa economiza deslocamento, mas mistura vida pessoal e profissional e pode isolar."),
 ("a igualdade salarial entre homens e mulheres","ambos","Mulheres ganham menos mesmo em funções iguais e acumulam mais trabalho doméstico não pago."),
 ("o cuidado com crianças pequenas e creches públicas","ambos","Sem vaga em creche, mães deixam de trabalhar ou estudar, e crianças perdem estímulos importantes."),
 ("a alimentação escolar saudável","ambos","Merenda de qualidade melhora aprendizagem e saúde, e pode comprar da agricultura familiar local."),
 ("a obesidade infantil","enem","Alimentos ultraprocessados e pouco movimento fazem crianças desenvolverem doenças antes vistas só em adultos."),
 ("o consumo consciente e o meio ambiente","ambos","Comprar sem pensar gera lixo, endividamento e pressão sobre recursos naturais."),
 ("a moda rápida e seus impactos ambientais","enem","Roupas baratas descartadas rapidamente consomem água e geram toneladas de resíduos têxteis."),
 ("o turismo sustentável","ambos","Turismo gera emprego, mas sem planejamento destrói praias, trilhas e o modo de vida local."),
 ("a preservação dos oceanos e das praias","ambos","Plástico, esgoto e pesca predatória ameaçam a vida marinha e quem vive do mar."),
 ("o desmatamento do Cerrado","ambos","O Cerrado, berço das águas do país, perde vegetação para agricultura e pecuária em ritmo acelerado."),
 ("as queimadas e a qualidade do ar","ambos","Fumaça de queimadas adoece populações inteiras e agrava problemas respiratórios."),
 ("a recuperação de áreas degradadas","ambos","Reflorestar nascentes e margens de rios protege água, solo e biodiversidade."),
 ("a segurança no trânsito","ambos","Excesso de velocidade, álcool e celular ao volante matam milhares de pessoas todos os anos."),
 ("o uso do celular no trânsito","ambos","Dirigir olhando a tela multiplica o risco de atropelamentos e colisões."),
 ("a saúde do trabalhador","concurso","Acidentes, esforço repetitivo e pressão por metas adoecem trabalhadores e custam à previdência."),
 ("a previdência social e o futuro das aposentadorias","concurso","Com população envelhecendo, garantir aposentadoria digna exige equilíbrio entre contribuições e benefícios."),
 ("a assistência social e o combate à pobreza","concurso","Programas de transferência de renda aliviam a fome, mas precisam vir com escola, saúde e emprego."),
 ("a gestão pública baseada em dados","concurso","Decisões tomadas com evidências evitam desperdício e permitem cobrar resultados de gestores."),
 ("a ética no serviço público","concurso","Conflitos de interesse e uso do cargo para benefício próprio corroem a confiança nas instituições."),
 ("o planejamento urbano e as enchentes","ambos","Ocupação de margens de rios e falta de drenagem transformam chuvas fortes em tragédias repetidas."),
 ("a arborização das cidades","ambos","Árvores reduzem calor, melhoram o ar e embelezam ruas, mas muitas cidades perdem áreas verdes."),
 ("a inclusão digital de idosos","ambos","Serviços bancários e públicos migraram para o celular, deixando idosos dependentes de terceiros."),
 ("a alfabetização de adultos","ambos","Adultos que não leem enfrentam dificuldade para trabalhar, votar com autonomia e ajudar os filhos na escola."),
 ("a formação de leitores na infância","enem","Crianças com livros em casa e biblioteca na escola desenvolvem linguagem e imaginação."),
 ("o papel das bibliotecas públicas","ambos","Bibliotecas oferecem livros, internet e estudo gratuito, mas muitas fecharam ou funcionam precariamente."),
 ("a valorização da ciência na sociedade","ambos","Negacionismo e cortes de verbas enfraquecem a confiança em vacinas, clima e outras evidências."),
 ("a relação entre tecnologia e democracia","ambos","Redes sociais ampliam vozes, mas algoritmos e robôs podem manipular o debate público."),
]

ANGULOS = [
 ("Desafios para lidar com {a} no Brasil",
  "Para argumentar, identifique as causas do problema, quem é mais afetado e quais obstáculos impedem a solução, propondo medidas viáveis com responsáveis definidos."),
 ("Caminhos para enfrentar {a} na sociedade brasileira",
  "Para argumentar, compare soluções já tentadas, mostre o que funcionou em outros lugares e defenda um caminho concreto, com etapas e responsáveis."),
 ("Impactos {de_a} na vida dos brasileiros",
  "Para argumentar, mostre efeitos concretos no cotidiano das pessoas, na economia e nos direitos garantidos pela Constituição Federal."),
 ("O papel do poder público e da sociedade em relação {a_a}",
  "Para argumentar, separe o que cabe ao Estado, às empresas, às famílias e a cada cidadão, sem atribuir tudo a um único responsável."),
 ("Como a educação e a informação podem ajudar a lidar com {a}",
  "Para argumentar, explique como conhecimento, campanhas e formação cidadã mudam comportamentos, sem tratar educação como solução mágica para tudo."),
]

CASO_AREAS = [
 ("Direito Administrativo","Licitações e contratos (Lei 14.133/2021)","A Lei 14.133/2021 exige planejamento, publicidade e julgamento objetivo nas contratações públicas."),
 ("Direito Administrativo","Atos administrativos e poder de polícia","Atos administrativos gozam de presunção de legitimidade, mas podem ser anulados se ilegais ou revogados por conveniência."),
 ("Direito Administrativo","Responsabilidade civil do Estado","O Estado responde objetivamente pelos danos que seus agentes causarem a terceiros, com direito de regresso."),
 ("Direito Administrativo","Servidores públicos e processo disciplinar","Nenhum servidor pode ser punido sem processo administrativo com ampla defesa e contraditório."),
 ("Direito Constitucional","Direitos e garantias fundamentais","Direitos fundamentais não são absolutos e podem ser ponderados quando colidem entre si."),
 ("Direito Constitucional","Organização do Estado e competências","A Constituição reparte competências entre União, estados e municípios para evitar conflitos e omissões."),
 ("Direito Constitucional","Controle de constitucionalidade","Leis contrárias à Constituição podem ser declaradas inconstitucionais pelo Poder Judiciário."),
 ("Direito Penal","Crimes contra a administração pública","Peculato, corrupção e prevaricação protegem a moralidade e o patrimônio público."),
 ("Direito Penal","Teoria do crime e excludentes","Legítima defesa, estado de necessidade e estrito cumprimento do dever legal excluem a ilicitude."),
 ("Direito Processual Penal","Inquérito policial e prisão em flagrante","A prisão em flagrante deve ser comunicada ao juiz e à família, com audiência de custódia."),
 ("Direito Processual Penal","Provas ilícitas","Provas obtidas com violação de direitos fundamentais são inadmissíveis no processo."),
 ("Direito Civil","Responsabilidade civil","Quem causa dano a outro por ato ilícito deve repará-lo, conforme os artigos 186 e 927 do Código Civil."),
 ("Direito Civil","Contratos e boa-fé objetiva","Contratos devem ser interpretados conforme a boa-fé e a função social."),
 ("Direito Civil","Direitos do consumidor","O Código de Defesa do Consumidor protege a parte vulnerável nas relações de consumo."),
 ("Direito Tributário","Crédito tributário e execução fiscal","O crédito tributário só pode ser cobrado após lançamento e inscrição em dívida ativa."),
 ("Direito Tributário","Imunidades e isenções tributárias","Imunidades são limites constitucionais ao poder de tributar; isenções dependem de lei."),
 ("Direito do Trabalho","Verbas rescisórias e jornada","A CLT regula jornada, horas extras, férias e verbas devidas na rescisão do contrato."),
 ("Direito do Trabalho","Assédio moral no trabalho","Humilhações repetidas no ambiente de trabalho geram indenização e podem rescindir o contrato."),
 ("Direito Previdenciário","Benefícios do RGPS","Aposentadorias e auxílios do INSS exigem qualidade de segurado, carência e fato gerador comprovado."),
 ("Direito Previdenciário","Auxílio por incapacidade","O benefício por incapacidade depende de perícia médica e da impossibilidade de trabalhar."),
 ("Português","Interpretação de texto e gramática","Interpretar exige relacionar informações do texto, inferir sentidos e dominar a norma culta."),
 ("Administração","Gestão de pessoas e liderança","Liderança, motivação e avaliação de desempenho influenciam resultados e clima organizacional."),
 ("Administração","Planejamento estratégico","Planejamento define missão, metas e indicadores para acompanhar se a organização avança."),
 ("Administração Pública","Governança e controle interno","Governança pública combina transparência, controle interno e responsabilização por resultados."),
 ("Contabilidade","Demonstrações contábeis","Balanço patrimonial e demonstração do resultado mostram a situação econômica e financeira da entidade."),
 ("Contabilidade Pública","Orçamento público e LRF","A Lei de Responsabilidade Fiscal limita gastos com pessoal e endividamento dos entes públicos."),
 ("Economia","Inflação e política monetária","O Banco Central usa a taxa de juros para controlar a inflação e estabilizar preços."),
 ("Economia","Desemprego e mercado de trabalho","Desemprego estrutural, cíclico e friccional têm causas e soluções diferentes."),
 ("Matemática Financeira","Juros simples e compostos","Juros compostos crescem sobre o montante acumulado e pesam em financiamentos longos."),
 ("Raciocínio Lógico","Proposições e conectivos","Negação, condicional e equivalências são a base das questões de lógica em concursos."),
 ("Informática","Segurança da informação","Senhas fortes, autenticação em dois fatores e backup protegem dados pessoais e institucionais."),
 ("Informática","Lei Geral de Proteção de Dados (LGPD)","A LGPD regula coleta, uso e compartilhamento de dados pessoais por empresas e órgãos públicos."),
 ("Saúde Pública","SUS e atenção básica","O SUS é universal e gratuito, organizado em atenção básica, média e alta complexidade."),
 ("Saúde Pública","Vigilância epidemiológica","Notificação de doenças e vacinação em massa controlam surtos e epidemias."),
 ("Educação","Gestão escolar e projeto político-pedagógico","A gestão democrática envolve comunidade, professores e alunos nas decisões da escola."),
 ("Educação","Inclusão escolar","Alunos com deficiência têm direito a atendimento educacional especializado e acessibilidade."),
 ("Serviço Social","Assistência social e SUAS","O SUAS organiza proteção social básica e especial para famílias em vulnerabilidade."),
 ("Meio Ambiente","Licenciamento ambiental","Atividades poluidoras dependem de licença prévia, de instalação e de operação."),
 ("Meio Ambiente","Crimes ambientais","A Lei 9.605/1998 pune condutas lesivas ao meio ambiente com sanções penais e administrativas."),
 ("Segurança Pública","Uso progressivo da força","A atuação policial deve ser proporcional, necessária e respeitar direitos humanos."),
 ("Trânsito","Infrações e penalidades do CTB","O Código de Trânsito Brasileiro classifica infrações e prevê multas, pontos e suspensão da CNH."),
 ("Direito Eleitoral","Propaganda eleitoral e abuso de poder","A propaganda tem prazos e limites para garantir igualdade entre candidatos."),
 ("Direito Financeiro","Despesa pública e empenho","Nenhuma despesa pública pode ser feita sem empenho prévio e dotação orçamentária."),
 ("Auditoria","Controle externo e Tribunais de Contas","Tribunais de Contas fiscalizam a aplicação de recursos públicos e julgam contas de gestores."),
 ("Fiscalização Tributária","Sonegação e planejamento tributário","Elisão fiscal é lícita; evasão, com fraude e simulação, é crime contra a ordem tributária."),
 ("Bancária","Crédito e inadimplência","Análise de crédito avalia capacidade de pagamento e risco antes de emprestar."),
 ("Bancária","Lavagem de dinheiro e compliance","Instituições financeiras devem identificar clientes e comunicar operações suspeitas ao COAF."),
 ("Atendimento ao Público","Qualidade no atendimento e ouvidoria","Ouvidorias recebem reclamações e ajudam a melhorar serviços públicos e privados."),
 ("Ética no Serviço Público","Conflito de interesses","Servidor não pode usar o cargo para benefício próprio ou de terceiros próximos."),
 ("Gestão de Projetos","Escopo, prazo e custo","Projetos fracassam quando escopo muda sem controle e prazos são irreais."),
]

CENARIOS = [
 ("decisão sob pressão de prazo",
  "Um(a) profissional da área recebe, faltando poucos dias para o prazo final, uma demanda envolvendo {assunto} ({materia}). Os documentos estão incompletos, um colega sugere decidir 'como sempre foi feito' e a chefia cobra rapidez. Ao conferir, percebe-se que o procedimento habitual pode contrariar a regra aplicável.",
  "Questões: (1) Qual é o problema central? (2) Quais normas ou princípios de {assunto} se aplicam? (3) Que providência deve ser adotada e por quê? (4) Quais riscos existem se nada for feito?"),
 ("conflito de interpretação entre áreas",
  "Em uma instituição, duas áreas interpretam de formas opostas uma regra de {assunto} ({materia}) e cada uma apresenta argumentos plausíveis. Você foi chamado(a) a emitir parecer e recomendar uma solução em poucos dias, sabendo que a decisão afetará muitas pessoas.",
  "Questões: (1) Resuma a controvérsia. (2) Qual interpretação é mais adequada e com base em quê? (3) Que alternativas existem e qual o impacto de cada uma? (4) Qual é a sua conclusão fundamentada?"),
 ("procedimento antigo fora de conformidade",
  "Após uma mudança recente relacionada a {assunto} ({materia}), um(a) profissional percebe que o procedimento antigo do setor deixou de estar em conformidade. Há pessoas já afetadas, possibilidade de prejuízo e dúvida sobre quem responde pelas falhas ocorridas.",
  "Questões: (1) Identifique o problema e os envolvidos. (2) Fundamente a análise em conceitos de {assunto}. (3) Proponha medidas corretivas e preventivas. (4) Indique responsabilidades e consequências possíveis."),
 ("informações conflitantes e sem histórico",
  "Um caso prático de {assunto} ({materia}) chega para orientação com informações conflitantes e sem histórico claro. Antes de agir, é preciso decidir o que apurar, qual base normativa ou teórica usar e como comunicar a decisão aos interessados.",
  "Questões: (1) Que pontos precisam ser esclarecidos? (2) Qual base normativa ou teórica se aplica? (3) Que decisão você adotaria? (4) Como justificaria essa decisão por escrito?"),
 ("reclamação de cidadão prejudicado",
  "Um cidadão procura o órgão afirmando ter sido prejudicado por uma decisão sobre {assunto} ({materia}) tomada sem que ele fosse ouvido. Ele pede revisão imediata e ameaça recorrer à Justiça e à imprensa. Os registros do atendimento são vagos.",
  "Questões: (1) Houve violação de algum direito? (2) Quais princípios de {assunto} foram ou não observados? (3) Como deve ser conduzida a revisão? (4) Que providências evitam repetição do problema?"),
 ("descoberta de irregularidade interna",
  "Durante uma conferência de rotina, um(a) servidor(a) descobre indícios de irregularidade envolvendo {assunto} ({materia}), possivelmente com participação de um colega antigo do setor. Não há prova conclusiva, apenas documentos inconsistentes.",
  "Questões: (1) Qual deve ser a primeira providência? (2) Como apurar sem acusar injustamente? (3) Quais normas de {assunto} e de ética se aplicam? (4) Que consequências podem decorrer da apuração?"),
 ("recursos insuficientes para atender a todos",
  "A demanda por um serviço ligado a {assunto} ({materia}) dobrou, mas a equipe e o orçamento continuam os mesmos. É preciso definir critérios de prioridade sem violar direitos nem favorecer conhecidos.",
  "Questões: (1) Quais critérios de prioridade são legítimos? (2) Como os princípios de {assunto} orientam essa escolha? (3) Como comunicar os critérios à população? (4) Quais riscos jurídicos e sociais existem?"),
 ("nova tecnologia e adaptação do serviço",
  "A instituição decidiu digitalizar um serviço de {assunto} ({materia}). Parte do público não tem internet nem familiaridade com tecnologia, e servidores antigos resistem à mudança, temendo erros e retrabalho.",
  "Questões: (1) Quais cuidados a implantação exige? (2) Como garantir acesso de quem está excluído digitalmente? (3) Que normas de {assunto} devem ser observadas? (4) Como avaliar se a mudança deu certo?"),
 ("denúncia anônima e apuração",
  "Chega uma denúncia anônima detalhada sobre suposto descumprimento de regra de {assunto} ({materia}) em um setor. A chefia quer uma resposta rápida, mas a denúncia não traz provas, apenas relatos e datas.",
  "Questões: (1) Denúncia anônima pode fundamentar apuração? (2) Que diligências iniciais são cabíveis? (3) Como proteger denunciado e denunciante? (4) Qual o desfecho adequado se nada for comprovado?"),
 ("emergência e decisão imediata",
  "Uma situação emergencial envolvendo {assunto} ({materia}) exige decisão imediata para evitar dano maior, mas a solução rápida pode atropelar formalidades previstas na regra. Há risco concreto para pessoas e para o patrimônio.",
  "Questões: (1) A urgência justifica flexibilizar formalidades? (2) Quais princípios de {assunto} limitam essa flexibilização? (3) Como registrar e justificar a decisão? (4) Que providências posteriores são necessárias?"),
]

def main():
    redacao = []
    for base, tipo, contexto in REDACAO_BASE:
        for modelo, orientacao in ANGULOS:
            art = base.split(" ")[0]
            contra = {"de": {"a":"da","o":"do","as":"das","os":"dos"},
                      "a": {"a":"à","o":"ao","as":"às","os":"aos"}}
            resto = base[len(art)+1:]
            tema = modelo.format(a=base,
                                 de_a=contra["de"][art]+" "+resto,
                                 a_a=contra["a"][art]+" "+resto)
            redacao.append([tipo, tema, contexto, orientacao])
    caso = []
    for materia, assunto, fundamento in CASO_AREAS:
        for rotulo, enunciado, questoes in CENARIOS:
            caso.append([
                materia, assunto,
                f"{assunto}: {rotulo}",
                enunciado.format(assunto=assunto, materia=materia) + "\n\n" + questoes.format(assunto=assunto),
                fundamento,
                "Ao responder, identifique o problema, fundamente com a norma ou conceito aplicável, aplique ao caso concreto e conclua com a providência recomendada e seus riscos.",
            ])
    assert len(redacao) == 500, len(redacao)
    assert len(caso) == 500, len(caso)
    assert len({r[1] for r in redacao}) == 500
    assert len({c[2] for c in caso}) == 500
    assert all(r[2] and r[3] for r in redacao)
    assert all(c[3] and c[4] and c[5] for c in caso)
    dados = {"redacao": redacao, "caso": caso}
    js = ("/* Banco guardado de temas (2026-12-26): 500 temas de redação +\n"
          "   500 temas de estudo de caso, todos com textos motivadores.\n"
          "   Carregado sob demanda (não pesa a abertura). Primeiro usa o\n"
          "   que já tem guardado; a IA só entra se não tiver tema\n"
          "   compatível ou se a pessoa pedir temas novos.\n"
          "   redacao: [tipo, tema, motivador1, motivador2]\n"
          "   caso: [materia, assunto, tema, enunciado, motivador1, motivador2] */\n"
          "window.TEMAS_BANCO=" + json.dumps(dados, ensure_ascii=False, separators=(",", ":")) + ";\n")
    with open("temas-banco.js", "w", encoding="utf-8") as f:
        f.write(js)
    print("redacao", len(redacao), "caso", len(caso), "bytes", len(js.encode()))

if __name__ == "__main__":
    main()
