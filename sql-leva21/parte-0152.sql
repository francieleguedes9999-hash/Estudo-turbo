insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista - Engenharia','CESGRANRIO','BNDES',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/120236/cesgranrio-2024-bndes-analista-engenharia-manha-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/120236/cesgranrio-2024-bndes-analista-engenharia-manha-gabarito.pdf','superior','Bancária','Nacional' from (values
('Engenharia','Produtos e serviços bancários','O risco é um custo sempre presente nos negócios e,
em finanças, pode ser entendido como uma medida de
incerteza associada aos retornos esperados de uma
decisão de investimento. Volatilidade e maturidade
dos retornos são importantes fatores que influenciam o
grau de risco de um ativo.
ASSAF NETO, Alexandre. Finanças Corporativas e Valor. 8. ed.
São Paulo: Atlas, 2021. p. 9.
Com base no período de 2020, 2021 e 2022, respecti
vamente, indica menor risco o ativo com volatilidade de
retornos anuais de','{"A": "2%, 5,5% e 8,2%", "B": "8%, 5,1% e 18,2%", "C": "10%, 13% e 15%", "D": "15%, 14,9% e 15,2%", "E": "30%, 33% e 35%"}'::jsonb,'D','A alternativa D é a correta: “15%, 14,9% e 15,2%”. Tema: Produtos e serviços bancários (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia','Produtos e serviços bancários','Alguns indicadores são relevantes, quando se trata de cri
térios para a avaliação de investimentos.
O indicador que representa o custo de oportunidade de
investir em um determinado projeto ou ativo é o(a)','{"A": "Payback", "B": "Fluxo de caixa", "C": "Valor Presente Líquido (VPL)", "D": "Taxa Interna de Retorno (TIR)", "E": "Taxa Mínima de Atratividade (TMA)"}'::jsonb,'E','A alternativa E é a correta: “Taxa Mínima de Atratividade (TMA)”. Tema: Produtos e serviços bancários (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia','Engenharia geral','Ao acompanhar o desempenho de uma empresa, na qual o Sistema BNDES possui investimentos, um analista constata
que a demanda pelos bens produzidos por essa empresa é muito elástica, com relação aos preços de suas concorrentes.
Isso quer dizer que, quando as concorrentes reduzem seus preços, tudo mais constante, a demanda pelos bens produzi
dos pela empresa analisada','{"A": "aumenta significativamente.", "B": "é estável, com relação às variações de preços das concorrentes.", "C": "varia pouco, com relação às reduções de preços das concorrentes.", "D": "se acomoda rapidamente, mantendo a parcela de mercado da empresa.", "E": "diminui mais do que proporcionalmente à redução de preços das concorrentes."}'::jsonb,'E','A alternativa E é a correta: “diminui mais do que proporcionalmente à redução de preços das concorrentes.”. Tema: Engenharia geral (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia','Química geral','A compreensão das informações contábeis além dos nú
meros brutos divulgados nas demonstrações financeiras
é fundamental. À vista disso, a análise horizontal define
uma tendência e ajuda a observar as mudanças nas vari
áveis financeiras, ao longo dos anos.
Nesse sentido, uma instituição financeira está avaliando a
evolução dos empréstimos de uma empresa, para fins de
análise de concessão de novos recursos, com base nas
seguintes informações:
• Ativo Total de 2021 de R$ 13.000.000,00;
• Ativo Total de 2022 de R$ 14.000.000,00;
• Ativo Total de 2023 de R$ 10.000.000,00;
• Empréstimos a pagar de 2021 de R$ 6.000.000,00;
• Empréstimos a pagar de 2022 de R$ 5.000.000,00; e
• Empréstimos a pagar de 2023 de R$ 7.000.000,00.
A evolução dos empréstimos dessa empresa em análise,
em 2023, foi de','{"A": "- 28,57%", "B": "-16%", "C": "7,69%", "D": "16,66%", "E": "40%"}'::jsonb,'E','A alternativa E é a correta: “40%”. Tema: Química geral (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista - Psicologia Organizacional','CESGRANRIO','BNDES',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/120237/cesgranrio-2024-bndes-analista-psicologia-organizacional-manha-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/120237/cesgranrio-2024-bndes-analista-psicologia-organizacional-manha-gabarito.pdf','superior','Bancária','Nacional' from (values
('Psicologia','Psicologia organizacional','Houve uma mudança de paradigma entre o que se entendia tradicionalmente por Recursos Humanos e o que se entende
atualmente por Gestão de Pessoas, como pode ser depreendido a partir da leitura do trecho abaixo.
[…] A outra escolha é visualizar as pessoas como parceiros das organizações. Como tais, elas seriam fornecedoras de
conhecimentos, habilidades, competências e, sobretudo, o mais importante aporte para as organizações: a inteligência
que proporciona decisões racionais e que imprime significado e rumo aos objetivos do negócio. Nesse sentido, as pes
soas constituem o capital humano e intelectual da organização. Organizações bem-sucedidas tratam seus colaborado
res como parceiros do negócio e fornecedores de competências e não como simples empregados contratados.
CHIAVENATO, I. Gestão de pessoas – o novo papel de recursos humanos na organização. 4. ed. Barueri, SP: Manole, 2014. Adaptado.
O paradigma descrito se diferencia de uma visão mais antiga e tradicional, especialmente ao rejeitar o tratamento de pes
soas apenas como','{"A": "colaboradores implicados", "B": "provedoras de competências", "C": "fomentadores de conhecimento", "D": "fornecedores de atividades", "E": "recursos produtivos Confrontador (4 + 1) Amigável"}'::jsonb,'E','A alternativa E é a correta: “recursos produtivos Confrontador (4 + 1) Amigável”. Tema: Psicologia organizacional (Psicologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Psicologia','Psicologia organizacional','O antigo papel do psicólogo aplicador de testes, para identificar o perfil adequado para a função a ser desempenhada,
foi transformado na função de um gestor de pessoas, que se preocupa com a escolha profissional, com o processo de
decisões, com a formação do trabalhador.
BOCK, A. M. M. et al. Psicologias: uma introdução ao estudo da psicologia. 15.ed. - São Paulo: Saraiva educação, 2018.
A transformação descrita está ligada a exigências que o modelo de gestão de pessoas atual requer dentro do contexto
organizacional.
Esse modelo trabalha com a noção de','{"A": "adequação à execução de funções", "B": "desenvolvimento de competências", "C": "ênfase operacional de tarefas", "D": "subordinação às hierarquias", "E": "alienação à organização"}'::jsonb,'B','A alternativa B é a correta: “desenvolvimento de competências”. Tema: Psicologia organizacional (Psicologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Psicologia','Gestão de pessoas','O aprendizado da liderança tem sido estimulado por cau
sa de conclusões recentes sobre eficácia gerencial, ba
seadas em alterações de comportamentos de liderança.
Uma dessas recentes conclusões é a seguinte:','{"A": "mudanças nos estilos de liderança afetam a eficácia da organização, mesmo considerando fatores contro láveis, internos às empresas e que impõem limites ge renciais diversos.", "B": "a eficácia da gerência não depende da capacidade do líder de influenciar a percepção individual sobre obje tivos e tarefas organizacionais nem da promoção de novas fontes de satisfação no trabalho.", "C": "a eficácia da liderança gerencial não depende do es tabelecimento de relações cooperativas com os su bordinados, já que é caracterizada por confiança mú tua e lealdade.", "D": "a liderança constitui um fenômeno grupal em que o compartilhamento do poder gerencial e a tentativa de aumentar o poder dos subordinados são menos efi cazes do que a prática da liderança na perspectiva individualista e heroica.", "E": "a liderança efetiva e compartilhada requer ação ge rencial prévia para mudar as expectativas dos subor dinados, tradicionalmente construídas com base na ideia de que o líder irá, por si só, comandar a organi zação e se responsabilizar pelos seus destinos."}'::jsonb,'E','A alternativa E é a correta: “a liderança efetiva e compartilhada requer ação ge rencial prévia para mudar as expectativas dos subor dinados, tradicionalmente construídas com base na ideia de que o líder irá, por si só, comandar a organi zação e se r”. Tema: Gestão de pessoas (Psicologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Psicologia','Psicologia organizacional','De acordo com a Resolução CFP no 02/2022, que regula
menta normas e procedimentos para a avaliação psicos
social no contexto da saúde e segurança do trabalhador,
é dever do psicólogo','{"A": "considerar a investigação das características pesso ais, psicopatológicas, ocupacionais e sociais do traba lhador.", "B": "produzir um atestado psicológico como documento re sultante da avaliação psicológica.", "C": "realizar a avaliação psicossocial de forma coletiva para incluir informações sobre o trabalho e o ambiente.", "D": "avaliar os aspectos individuais e coletivos do trabalho, do ambiente e da gestão indicados pela instituição.", "E": "realizar entrevista devolutiva do processo de avaliação psicossocial e informar os resultados encontrados."}'::jsonb,'E','A alternativa E é a correta: “realizar entrevista devolutiva do processo de avaliação psicossocial e informar os resultados encontrados.”. Tema: Psicologia organizacional (Psicologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário','CESGRANRIO','Banco da Amazônia (BASA)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/121419/cesgranrio-2024-banco-da-amazonia-tecnico-bancario-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/121419/cesgranrio-2024-banco-da-amazonia-tecnico-bancario-gabarito.pdf','medio','Bancária','Norte' from (values
('Ética no Serviço Público','Ética e compliance','Um economista, com doutorado em prestigiada universi
dade americana, foi convidado para compor o Conselho
de Administração de um Banco. Tendo assumido o cargo,
deparou-se com inúmeros pleitos de aumento dos valores
recebidos por diversos colaboradores em decorrência das
funções e dos cargos ocupados.
Nos termos do Estatuto Social do Banco da Amazônia,
o órgão que assessora o Conselho de Administração em
processos referentes a administradores, conselheiros fis
cais e demais membros de órgãos estatutários é o Comitê
de Pessoas, Elegibilidade, Sucessão e','{"A": "Indicação", "B": "Progressão", "C": "Avaliação", "D": "Remuneração", "E": "Projeção"}'::jsonb,'D','A alternativa D é a correta: “Remuneração”. Tema: Ética e compliance (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Atualidades','Redes de computadores','Um grupo financeiro desenvolverá uma solução tecnoló
gica voltada para alguns serviços financeiros. Os serviços
serão oferecidos através de um tipo de sistema computa
cional, cujas características principais são:
(i) tratar de serviços para acesso a saldo e a extrato da
conta;
(ii) possuir medidas de segurança limitadas à autentica
ção em dois fatores, sem a necessidade de criptogra
fia ou de outras tecnologias avançadas;
(iii) notificar o usuário quando um pagamento ou uma
transferência forem realizados;
(iv) garantir compatibilidade com uma ampla variedade
de dispositivos e de sistemas operacionais; e
(v) oferecer uma interface mais amigável para os usuá
rios, facilitando o acesso para pessoas com diferentes
níveis de habilidade digital.
A forma adequada para implantar essa solução tecnológi
ca é através do uso de','{"A": "aplicativo Mobile Banking", "B": "bluetooth em caixas eletrônicos", "C": "software com protocolo ATM CBR", "D": "página Web com melhor usabilidade", "E": "navegadores com extensões de acesso a bancos"}'::jsonb,'A','A alternativa A é a correta: “aplicativo Mobile Banking”. Tema: Redes de computadores (Atualidades); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
