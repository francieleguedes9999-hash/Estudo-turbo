insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Universitário - Advogado','CESGRANRIO','Universidade do Estado de Mato Grosso (UNEMAT)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/105092/cesgranrio-2024-unemat-advogado-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 20/03/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/105092/cesgranrio-2024-unemat-advogado-gabarito.pdf','superior','Educação','Centro-Oeste' from (values
('Direito','Direito administrativo','D ajuizou ação em face de uma pequena empreiteira,
por meio da qual requereu o pagamento de um milhão
de reais como indenização por danos materiais sofridos
em sua residência por suposto ato ilícito da empresa. Ale
gando não ter como aguardar o trânsito em julgado da
sentença, avançada idade e a necessidade de realização
de reformas em sua casa para resolução dos prejuízos
sofridos, D requereu a tutela de urgência para que o va
lor pretendido lhe fosse imediatamente pago. Após o re
gular processamento do feito, o juízo proferiu sentença
julgando procedente o pedido autoral e concedendo a tu
tela provisória de urgência para que a empresa pagasse
o valor de um milhão de reais a D. Irresignada, tanto por
discordar da sentença proferida, que considera incorreta,
pois o prejuízo sofrido não seria de sua responsabilidade,
quanto porque o pagamento do valor pleiteado pode lhe
levar à falência, por ser pequena, a empresa consulta seu
advogado sobre quais providências podem ser tomadas
na atual fase recursal.
À luz do Código de Processo Civil, o advogado deverá
informar que a apelação','{"A": "interposta pela empresa terá efeito suspensivo auto mático, só sendo devido o pagamento do valor pleite ado após o seu julgamento.", "B": "não terá efeito suspensivo, sendo que, para pleiteá -lo, a empresa pode formular pedido de concessão de efeito suspensivo, por meio de requerimento sempre dirigido ao presidente do tribunal.", "C": "não terá efeito suspensivo, podendo o apelado pro mover o pedido de cumprimento provisório depois de publicada a sentença.", "D": "interposta tem efeito suspensivo, razão pela qual o relator poderá deferir pedido do apelado para deter minar o imediato pagamento do valor deferido na sen tença, caso verifique haver perigo na demora.", "E": "não terá efeito suspensivo, podendo a eficácia da sentença ser suspensa pelo relator se houver risco de dano, ainda que não seja grave."}'::jsonb,'C','A alternativa C é a correta: “não terá efeito suspensivo, podendo o apelado pro mover o pedido de cumprimento provisório depois de publicada a sentença.”. Tema: Direito administrativo (Direito); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Direito','Poderes da República','Um economista, responsável pela gestão do orçamento
do estado B, utiliza como parâmetro para sua atividade as
normas federais que cuidam da boa gestão financeira e
que recomendam a previsão de receitas como base para
a construção do planejamento estatal.
Nos termos da Lei Complementar Federal no 101/2000,
a reestimativa de receita por parte do Poder Legislativo
só será admitida se for comprovado erro ou omissão de
ordem','{"A": "politica ou social", "B": "técnica ou legal", "C": "pessoal ou conciliatória", "D": "preponderante ou acolhedora", "E": "construtiva ou permissiva"}'::jsonb,'B','A alternativa B é a correta: “técnica ou legal”. Tema: Poderes da República (Direito); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Direito','Aplicativos de escritório','Foi criada uma planilha no MS Excel 2016 contendo uma
lista de preços de verduras. Essa planilha tem duas colu
nas: na primeira, estão os nomes das verduras, ocupando
as células de J2 a J9; na segunda, estão os preços cor
respondentes dessas verduras, ocupando as células de
K2 a K9.
Nesse cenário, para que a célula G3 exiba o maior preço
dentre os preços das verduras listadas, é adequado usar,
nessa célula, a seguinte fórmula:','{"A": "=MAIOR(K2:K9)", "B": "=MÁXIMO(J2:J9)", "C": "=MAIOR(J2:J9,1,K2:K9)", "D": "=MÁXIMO(K2:K9)", "E": "=MAIOR(J2:K9,G3)"}'::jsonb,'D','A alternativa D é a correta: “=MÁXIMO(K2:K9)”. Tema: Aplicativos de escritório (Direito); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Universitário - Assistente Social','CESGRANRIO','Universidade do Estado de Mato Grosso (UNEMAT)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/105093/cesgranrio-2024-unemat-assistente-social-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 20/03/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/105093/cesgranrio-2024-unemat-assistente-social-gabarito.pdf','superior','Educação','Centro-Oeste' from (values
('Serviço Social','Fundamentos do Serviço Social','Num projeto de intervenção, o assistente social priorizou
as denúncias das pessoas idosas que têm seu direito ao
transporte desrespeitado. No sistema de transporte públi
co, essas pessoas sofrem violência praticada pelas em
presas de ônibus e pelo Estado, que não cumprem nem
fazem valer a legislação que assegura os direitos dos ido
sos, expondo-os à discriminação e ao preconceito.
Ao especificar, em seu projeto de trabalho, a expressão
da questão social sobre a qual pretende intervir, o assis
tente social definiu o(a)','{"A": "objetivo", "B": "objeto", "C": "recurso", "D": "método", "E": "meta"}'::jsonb,'B','A alternativa B é a correta: “objeto”. Tema: Fundamentos do Serviço Social (Serviço Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Serviço Social','Políticas públicas','A política neoliberal e a contrarreforma do Estado brasilei
ro reduziram drasticamente os investimentos públicos na
área social, com os cortes dos gastos e a transferência de
serviços sociais para o setor privado e para o chamado
“terceiro setor”. A falta de investimento e o sucateamento
dos serviços públicos têm gerado não apenas a queda da
sua qualidade, mas também a aplicação de critérios de
elegibilidade na sua execução, inflexionando o trabalho
do assistente social.
Como esses aspectos se expressam na prestação dos
serviços sociais no setor público?','{"A": "Ampliação das políticas públicas de seguridade e refi lantropização da prestação dos serviços sociais.", "B": "Intensificação dos procedimentos burocráticos e re versão das medidas de austeridade nos serviços so ciais.", "C": "Aumento da transparência na gestão dos serviços so ciais e desuniversalização dos direitos sociais.", "D": "Crescimento da pressão nas demandas dos usuários por serviços sociais e seletividade dos atendimentos.", "E": "Alargamento da cobertura dos serviços sociais e re forço da cultura do arbítrio e da ideologia do favor."}'::jsonb,'D','A alternativa D é a correta: “Crescimento da pressão nas demandas dos usuários por serviços sociais e seletividade dos atendimentos.”. Tema: Políticas públicas (Serviço Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Serviço Social','Fundamentos do Serviço Social','No desenvolvimento de um processo penal, foi solicitado
ao assistente social que avaliasse a concessão de pro
gressão de regime fechado para o semiaberto de um de
terminado detento. Para isso, o assistente social realizou
pesquisa bibliográfica, documental e fez entrevista com
o preso para colher informações sobre: vida prisional;
relações familiares; afetividade; escolarização; profissio
nalização; trabalho; acesso aos direitos; experiências e
perspectivas de vida.
Nesse caso, para se posicionar favoravelmente ou não à
concessão da progressão de regime ao preso, o assisten
te social procedeu a um(a)','{"A": "estudo social", "B": "despacho processual", "C": "laudo psicológico", "D": "instrução processual", "E": "vistoria social"}'::jsonb,'A','A alternativa A é a correta: “estudo social”. Tema: Fundamentos do Serviço Social (Serviço Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Serviço Social','Direitos e garantias fundamentais','O conceito de seguridade social expresso na Constituição
de 1988 foi um dos grandes avanços no processo de re
democratização da sociedade brasileira. Apesar de estar
restrito às políticas de saúde, previdência e assistência
social, o conceito de seguridade adquiriu um sentido de
maior socialização da política, assegurando a participa
ção da população, por meio de organizações representa
tivas, na formulação das políticas e no controle das ações
em todos os níveis.
Como exemplos de mecanismo de controle social têm-se
a(o)','{"A": "mídia e a rede social", "B": "referendo e o voto censitário", "C": "enquete e a pesquisa de opinião", "D": "conferência e o conselho de política", "E": "orçamento e o planejamento estratégico"}'::jsonb,'D','A alternativa D é a correta: “conferência e o conselho de política”. Tema: Direitos e garantias fundamentais (Serviço Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Serviço Social','Ética e compliance','Um assistente social, durante uma entrevista no domicí
lio de uma beneficiária de um programa social, não lhe
informou sobre a utilização de um recurso audiovisual in
dispensável ao acesso de suas informações, nem sobre a
forma como seriam sistematizados os dados obtidos so
bre suas condições de vida. Por esse motivo, o assistente
social foi penalizado com uma advertência reservada pelo
Conselho Regional de Serviço Social (CRESS). Porém,
após duas convocações, o profissional não compareceu
ao local nem atendeu aos prazos estipulados para rece
ber a penalidade.
Nesse caso, segundo o Código de Ética do Assistente So
cial, a advertência reservada','{"A": "é convertida em multa a ser quitada em 30 dias.", "B": "é convertida em suspensão de 2 anos.", "C": "interdita o exercício profissional por 30 dias.", "D": "prescreve em 2 anos.", "E": "deixa de ser confidencial e passa a ser pública."}'::jsonb,'E','A alternativa E é a correta: “deixa de ser confidencial e passa a ser pública.”. Tema: Ética e compliance (Serviço Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Serviço Social','Normas Regulamentadoras - NRs','A construção de uma educação emancipadora deve ul
trapassar as possibilidades de uma educação cidadã nos
limites da atual política educacional, sob a hegemonia do
capital. Para isso, é necessário a ressignificação da ci
dadania nos processos de ampliação dos direitos sociais,
de sedimentação de políticas sociais implementadas pelo
Estado como resposta às lutas da classe trabalhadora
pela sua efetiva emancipação e transformação social.
Desse modo, essa ultrapassagem implica','{"A": "incentivar a ampliação de financiamento e crédito para a educação, repassando recursos do fundo pú blico para a esfera privada.", "B": "operacionalizar tecnicamente os programas assis tenciais, difundindo acriticamente os paradigmas que sustentam a educação inclusiva.", "C": "internalizar os consensos necessários à reprodução ampliada do capital, transpondo a pedagogia empre sarial para o campo educacional.", "D": "reforçar as estratégias educacionais e os investimen tos capitaneados pelos organismos multilaterais, ele vando a lucratividade na educação.", "E": "desencadear processos de autoconsciência e ação política, visando à superação do capitalismo e suas formas de institucionalização dos direitos sociais."}'::jsonb,'E','A alternativa E é a correta: “desencadear processos de autoconsciência e ação política, visando à superação do capitalismo e suas formas de institucionalização dos direitos sociais.”. Tema: Normas Regulamentadoras - NRs (Serviço Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Serviço Social','Direitos e garantias fundamentais','No Brasil, a violação dos direitos humanos se expressa
por meio de homicídios, chacinas, sequestros e desapa
recimentos, atingindo integrantes de movimentos dos tra
balhadores sem-terra, sem-teto, crianças, adolescentes,
mulheres, negros, travestis, transgêneros, quilombolas,
indígenas, ou seja, por vários tipos de violências. Com
isso, crescem os movimentos que lutam contra todas as
formas de exploração, dominação, opressão e discrimi
nação.
Sob a perspectiva do projeto ético-político vigente, o de
bate sobre os direitos humanos deve','{"A": "conceber o homem como um ser universal abstrato e portador de direitos destituídos de seus condicionan tes históricos.", "B": "considerar que a constituição dos direitos é deter minada por uma essência metafísica ou natural que transcende a história.", "C": "encarar os direitos como naturais e com particularida des históricas imunes às determinações de classe.", "D": "compreender os direitos como parte de uma essên cia humana universal, imutável e predeterminada à história.", "E": "tomar os direitos como valor ético-político e forma his tórica de realização de valores e necessidades."}'::jsonb,'E','A alternativa E é a correta: “tomar os direitos como valor ético-político e forma his tórica de realização de valores e necessidades.”. Tema: Direitos e garantias fundamentais (Serviço Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
