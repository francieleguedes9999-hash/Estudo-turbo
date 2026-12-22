insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista - Direito','CESGRANRIO','BNDES',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/120234/cesgranrio-2024-bndes-analista-direito-manha-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/120234/cesgranrio-2024-bndes-analista-direito-manha-gabarito.pdf','superior','Bancária','Nacional' from (values
('Direito','Gestão de projetos','Uma sociedade por ações deseja ampliar os seus ne
gócios e busca financiamento para seus novos projetos.
Sendo de capital fechado, essa sociedade projeta sua
transformação em companhia de capital aberto e consulta
advogados especialistas em mercado de capitais sobre
como proceder nesse caso.
Nos termos da Lei no 6.385/1976, dentre os vários de
veres impostos pela Comissão de Valores Mobiliários às
sociedades por ela fiscalizadas, exige-se que as informa
ções sobre o empreendimento ou o projeto sejam audita
das por auditor nela registrado e','{"A": "residente", "B": "certificado", "C": "contratado", "D": "especialista", "E": "independente"}'::jsonb,'E','A alternativa E é a correta: “independente”. Tema: Gestão de projetos (Direito); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Direito','Direito administrativo','O BNDES realizou com uma empresa um contrato de
prestação de serviços cujo objeto é a manutenção do
equipamento de informática. A empresa contratada so
brestou a execução do contrato sob alegação de que o re
colhimento dos encargos oriundos da rescisão contratual
de alguns de seus empregados a onerou demasiadamen
te, ensejando o desequilíbrio econômico-financeiro.
Nos termos da Lei no 14.133/2021,','{"A": "o BNDES será responsável pelos encargos fiscais re sultantes da execução do contrato.", "B": "o BNDES será responsável pelos encargos trabalhis tas resultantes da execução do contrato.", "C": "o BNDES será responsável pelos encargos comer ciais resultantes da execução do contrato.", "D": "o BNDES será responsável pelos encargos previden ciários resultantes da execução do contrato.", "E": "somente o contratado será responsável pelos encar gos trabalhistas, previdenciários, fiscais e comerciais resultantes da execução do contrato."}'::jsonb,'E','A alternativa E é a correta: “somente o contratado será responsável pelos encar gos trabalhistas, previdenciários, fiscais e comerciais resultantes da execução do contrato.”. Tema: Direito administrativo (Direito); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Direito','Currículo e BNCC','Um economista renomado, com doutorado concluído em
uma instituição americana, retornou ao Brasil e apresen
tou seu currículo para instituições financeiras privadas,
tendo sido contratado em razão de sua experiência em
macroeconomia. Após passagem pelo sistema bancário
nacional, foi convidado para integrar diretoria do Banco
Central do Brasil (BCB), cujos contornos normativos fo
ram modificados por nova legislação.
Nos termos da Lei Complementar no 179/2021, foi estabe
lecida a autonomia do BCB com o objetivo de zelar pela
estabilidade e pela eficiência do sistema financeiro, de su
avizar as flutuações do nível de atividade econômica e de
fomentar o','{"A": "pleno emprego", "B": "fator competitivo", "C": "liberalismo nacional", "D": "crescimento monetário", "E": "desenvolvimento social"}'::jsonb,'A','A alternativa A é a correta: “pleno emprego”. Tema: Currículo e BNCC (Direito); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista - Economia','CESGRANRIO','BNDES',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/120235/cesgranrio-2024-bndes-analista-economia-manha-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/120235/cesgranrio-2024-bndes-analista-economia-manha-gabarito.pdf','superior','Bancária','Nacional' from (values
('Economia','Economia geral','Nas últimas décadas, a maioria dos Bancos Centrais
abandonou a execução da política monetária de forma
discricionária e passou a manejá-la através de regras es
tritas de fixação da taxa de juros nominal básica de curto
prazo (denominada policy rate). A equação seguinte ex
pressa a regra de Taylor, a mais conhecida regra de políti
ca monetária, utilizada por diversos Bancos Centrais que
perseguem metas de inflação, explícitas ou implícitas, na
atualidade:
*
Y
Y
i
r *
*
100
,
*
Y


-


=
+p + a p - p
+ b
⋅




em que
i é a taxa de juros nominal básica de curto prazo, fixada
pelo Banco Central;
r* é a taxa de juros real neutra;
p é a taxa de inflação efetivamente observada;
p* é a meta de inflação;
Y é o PIB real efetivo;
Y* é o PIB real potencial (de pleno-emprego);
a e b são os pesos concedidos pela autoridade monetária
aos objetivos de alcançar a meta de inflação e de atingir o
pleno-emprego, respectivamente;
e os subscritos t são o período de tempo (anual).
(
)
t
t
t
t
t
t
Considere um Banco Central que maneje a política mo
netária, de acordo, estritamente, com a regra de Taylor,
conferindo pesos iguais aos objetivos de manter a esta
bilidade de preços e de atingir o pleno-emprego, ou seja,
α e β = 0,5. Admita, adicionalmente, que, ao decidir fixar
a taxa de juros nominal básica de curto prazo i, o Conse
lho de Política Monetária (Copom) desse Banco Central
baseie-se nos seguintes indicadores:
r* = 4%
pt = 6% a.a.
p* = 3% a.a.
Na hipótese de que o hiato do produto seja igual a zero e
o Banco Central se oriente pela regra de Taylor, o Copom
deverá fixar a taxa nominal básica de juros de curto prazo
i, de tal sorte que essa mesma taxa, em termos reais (isto
é, a taxa de juros real básica de curto prazo, ex post), seja','{"A": "1,5 ponto percentual acima da taxa de juros real neu tra", "B": "2,5 pontos percentuais acima da taxa de juros real neutra", "C": "5,5 pontos percentuais acima da taxa de juros real neutra", "D": "11,5 pontos percentuais acima da taxa de juros real neutra", "E": "igual à taxa de juros real neutra"}'::jsonb,'A','A alternativa A é a correta: “1,5 ponto percentual acima da taxa de juros real neu tra”. Tema: Economia geral (Economia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Economia','Economia geral','Na atualidade, a economia brasileira funciona sob o regi
me de câmbio flutuante e com elevada mobilidade (em
bora imperfeita) de capitais. Admita, então, que sejam
válidas as hipóteses inerentes ao modelo de Mundell-Fle
ming (modelo IS-LM-BP) e que a economia se encontre
em uma situação de equilíbrio inicial. Considere, adicio
nalmente, que o governo brasileiro adote uma política fis
cal bastante expansionista, caracterizada pelo incremento
de investimentos públicos.
De acordo com o modelo de Mundell-Fleming, os efeitos
finais, decorrentes da referida política fiscal expansionis
ta, sobre a taxa de juros, a taxa de câmbio Real/Dólar (R$/
US$) e a renda agregada no país, comparativamente à
situação prevalecente no equilíbrio inicial, serão, respecti
vamente, os seguintes:','{"A": "aumento, aumento e aumento", "B": "aumento, redução e nulo", "C": "aumento, redução e aumento", "D": "redução, aumento e aumento", "E": "redução, aumento e nulo"}'::jsonb,'C','A alternativa C é a correta: “aumento, redução e aumento”. Tema: Economia geral (Economia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista - Engenharia','CESGRANRIO','BNDES',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/120236/cesgranrio-2024-bndes-analista-engenharia-manha-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/120236/cesgranrio-2024-bndes-analista-engenharia-manha-gabarito.pdf','superior','Bancária','Nacional' from (values
('Engenharia','Economia geral','Derivativos financeiros são instrumentos cujo valor é de
rivado de um ativo subjacente. Os derivativos podem ser
utilizados de quatro formas: como mecanismo de prote
ção, alavancagem, especulação e arbitragem.
Quando um agente econômico assume uma posição no
mercado futuro ou de opções, sem uma posição corres
pondente no mercado à vista, com objetivo de operar a
tendência de preços do mercado, sua atuação tem a fi
nalidade de','{"A": "arbitragem", "B": "hedge", "C": "alavancagem", "D": "especulação", "E": "proteção"}'::jsonb,'D','A alternativa D é a correta: “especulação”. Tema: Economia geral (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia','Normas Regulamentadoras - NRs','A teoria dos mercados eficientes é a aplicação da teoria
de expectativas racionais à determinação de preços dos
títulos nos mercados financeiros. Segundo essa teoria, os
preços vigentes dos títulos refletirão todas as informações
disponíveis, de forma que todas as oportunidades inex
ploradas de lucros sejam eliminadas.
Na hipótese de mercados eficientes,','{"A": "a flutuação nos preços das ações pode ser muito maior do que a flutuação associada aos fundamentos econômicos.", "B": "a eliminação das oportunidades inexploradas de lu cros não requer que todos os seus participantes te nham informação perfeita.", "C": "as evidências empíricas indicam que a teoria dos mercados eficientes pode ser um ponto de partida importante para a avaliação do comportamento dos mercados, confirmando inclusive o chamado efeito da pequena empresa.", "D": "os preços dos ativos estão corretos, pois refletem to das as informações públicas e privadas disponíveis, considerando-se a versão fraca dessa hipótese.", "E": "os mercados podem ser influenciados por comporta mentos irracionais, como manias de mercado e pâni co generalizado."}'::jsonb,'B','A alternativa B é a correta: “a eliminação das oportunidades inexploradas de lu cros não requer que todos os seus participantes te nham informação perfeita.”. Tema: Normas Regulamentadoras - NRs (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia','Produtos e serviços bancários','As operações financeiras de captação e aplicação de re
cursos são desenvolvidas por instituições e instrumentos
financeiros. Os investimentos financeiros são classifica
dos em monetários e não monetários.
Representam investimentos financeiros monetários','{"A": "Ações", "B": "Debêntures", "C": "Letras de Câmbio", "D": "Certificados de Depósitos Bancários", "E": "Depósitos bancários movimentáveis à vista"}'::jsonb,'E','A alternativa E é a correta: “Depósitos bancários movimentáveis à vista”. Tema: Produtos e serviços bancários (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia','Agropecuária','As ameaças que se apresentam em cada setor da eco
nomia brasileira são distintas e estão intimamente rela
cionadas tanto a questões conjunturais quanto a fatores
estruturais específicos.
Considerando-se o contexto brasileiro, qual ameaça estru
tural é relevante para o setor correspondente?','{"A": "Biocombustíveis: a rápida disrupção tecnológica re presenta uma forte ameaça para a estabilidade desse setor.", "B": "Energia elétrica: a intensa rivalidade entre concorren tes estabelecidos é uma ameaça significativa para esse setor.", "C": "Automotivo: o elevado poder de barganha de fornece dores altamente concentrados é uma ameaça crítica para esse setor.", "D": "Mineração: as relativamente baixas barreiras de en trada representam uma ameaça importante para a competitividade desse setor.", "E": "Agronegócio: a entrada de novos competidores, espe cialmente no segmento de agricultura familiar e orgâ nica, é uma ameaça relevante para esse setor."}'::jsonb,'A','A alternativa A é a correta: “Biocombustíveis: a rápida disrupção tecnológica re presenta uma forte ameaça para a estabilidade desse setor.”. Tema: Agropecuária (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia','Engenharia geral','Uma empresa S.A. possui um Patrimônio Líquido no iní
cio do ano de R$ 20.000.000,00. Considere uma taxa de
juros de mercado de 10% a.a. A empresa possui um único
produto e o vende por R$ 1.000,00. Os custos e as despe
sas variáveis por unidade são de R$ 500,00. O custo e as
despesas fixas anuais são de R$ 5.000.000,00.
Se o volume de vendas ao fim do ano for de 22.000 unida
des, o Ponto de Equilíbrio Contábil, o Resultado Contábil
e o Resultado Econômico serão, respectivamente, de','{"A": "10.000, R$ 6.000.000,00 e R$ 4.000.000,00", "B": "10.000, R$ 4.000.000,00 e R$ 6.000.000,00", "C": "10.000, R$ 5.000.000,00 e R$ 5.000.000,00", "D": "14.000, R$ 6.000.000,00 e R$ 4.000.000,00", "E": "14.000, R$ 4.000.000,00 e R$ 6.000.000,00"}'::jsonb,'A','A alternativa A é a correta: “10.000, R$ 6.000.000,00 e R$ 4.000.000,00”. Tema: Engenharia geral (Engenharia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
