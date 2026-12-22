insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Científico - Tecnologia da Informação','CESGRANRIO','Banco da Amazônia (BASA)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/121420/cesgranrio-2024-banco-da-amazonia-tecnico-cientifico-tecnologia-da-informacao-prova.pdf | Gabarito oficial Cesgranrio (gabarito final oficial após avaliação dos recursos), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/121420/cesgranrio-2024-banco-da-amazonia-tecnico-cientifico-tecnologia-da-informacao-gabarito.pdf','superior','Bancária','Norte' from (values
('Português','Interpretação de texto','ANDRADE, Carlos Drummond de. Contos plausíveis. São Pau
lo: Companhia das Letras, 2012.
1
O tema central desse texto pode ser assim resumido:','{"A": "As fofocas resultam em discórdia.", "B": "A devoção extrema leva à loucura.", "C": "Os segredos destroem as amizades.", "D": "O trabalho é a chave para o sucesso.", "E": "O desentendimento fragiliza as relações. 2"}'::jsonb,'A','A alternativa A é a correta: “As fofocas resultam em discórdia.”. Tema: Interpretação de texto (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Português','Coesão e referência','A frase em que a colocação do pronome átono se está de
acordo com a norma-padrão da língua portuguesa é:','{"A": "As plantas nunca desentenderam-se naquele jardim.", "B": "Caso unam-se contra o jardineiro, ele não terá chance.", "C": "Ele diuturnamente se dedicava a decifrar aquele códi go.", "D": "Plantas de diferentes espécies não entender-se-ão jamais.", "E": "Se impressionar com o mistério da fala das plantas é normal."}'::jsonb,'C','A alternativa C é a correta: “Ele diuturnamente se dedicava a decifrar aquele códi go.”. Tema: Coesão e referência (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário I','CESGRANRIO','Banco do Estado de Sergipe (BANESE)',2025,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/130331/cesgranrio-2025-banese-tecnico-bancario-i-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 15/04/2025 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/130331/cesgranrio-2025-banese-tecnico-bancario-i-gabarito.pdf','medio','Bancária','Nordeste' from (values
('Ética no Serviço Público','Ética e compliance','O Departamento de Recursos Humanos do Banese é pre
ocupado com o contínuo aprendizado dos colaboradores
da instituição, buscando não somente o aperfeiçoamento
intelectual, mas a relação de integração entre as pessoas.
Um dos temas recorrentes consiste em divulgar os crité
rios de boa administração, considerados como de boa go
vernança corporativa.
Nesse sentido, todos devem desempenhar suas funções
com diligência, independência e com vistas à geração de
valor','{"A": "sustentável no longo prazo.", "B": "consistente no lucro variável.", "C": "intrínseco para tornar perene a relação com a socie dade.", "D": "destinado a tornar mais atrativa a aquisição da socie dade.", "E": "social prevalecendo sobre o aspecto econômico de atuação."}'::jsonb,'A','A alternativa A é a correta: “sustentável no longo prazo.”. Tema: Ética e compliance (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('História','Normas Regulamentadoras - NRs','A criação da província de Sergipe ocorreu em meio às
controvérsias entre a monarquia portuguesa e a Assem
bleia Constituinte estabelecida pela Revolta do Porto de
1820. Sobre essas questões, a historiadora Edna Maria
Antônio escreveu
O novo governador de Sergipe, Carlos César Burlama
qui, assumiu o posto em fevereiro de 1821 e, contrá
rio às ordens das Cortes, iniciou a estratégia de com
bate às ideias liberais na capitania. Estava ciente da
deposição dos agentes metropolitanos na capitania da
Bahia por uma Junta de Governo Provisório, de perfil
político constitucional federalista e a favor das Cortes
portuguesas, que assumiu o poder e possuía ligações
familiares e econômicas em Sergipe.
ANTÔNIO, E. M. M. O constitucionalismo luso-brasileiro na cultu
ra política da independência: a Capitania de Sergipe. Revista do
Instituto Histórico e Geográfico de Sergipe. v. 1, n. 44, p.119,
2015.
De acordo com a perspectiva demonstrada pela autora, o
governador Burlamaqui pretendia consolidar a emancipa
ção do estado reforçando o(a)','{"A": "ligação com a junta provisória da Bahia", "B": "caráter democrático do governo sergipano", "C": "proximidade com a família real portuguesa", "D": "endosso ao constitucionalismo da assembleia", "E": "liberalismo em continuação à insurreição de 1817"}'::jsonb,'C','A alternativa C é a correta: “proximidade com a família real portuguesa”. Tema: Normas Regulamentadoras - NRs (História); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Assistência social - SUAS','De 2020 a 2023, a Justiça do Trabalho, em todas as
suas instâncias, julgou 419.342 ações envolvendo as
sédio moral e assédio sexual. O volume de processos
julgados sobre assédio sexual cresceu 44,8% no perío
do, e os de assédio moral aumentaram 5%.
Disponível em: https://www.tsj.jus.br/em-tres-anos-justica-dotrabalho-julgou-mais-de-400-mil-casos-de-assedio-moral-esexual/. Acesso em: 23 fev. 2025.
Considerando-se que, no Brasil, o assédio sexual é tipifi
cado como crime há mais de 20 anos e que há uma sub
notificação de crimes de natureza sexual, o aumento das
denúncias evidencia','{"A": "a conscientização, notadamente das mulheres, quanto ao caráter criminoso e intolerável do assédio sexual.", "B": "a inexistência ou fragilidade das instâncias corporati vas de apoio às vítimas de assédio sexual.", "C": "a ampla proteção da vítima quanto exposição pública de assédio sexual sofrido.", "D": "o desmonte da cultura do assédio, fruto do passado escravocrata e patriarcal da sociedade brasileira.", "E": "as baixas taxas de punição dos processos disciplina res por assédio sexual."}'::jsonb,'A','A alternativa A é a correta: “a conscientização, notadamente das mulheres, quanto ao caráter criminoso e intolerável do assédio sexual.”. Tema: Assistência social - SUAS (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Ética e compliance','A integridade é um dos pilares da segurança da informa
ção. O controle de integridade permite determinar altera
ção ou destruição intencional e alteração ou perda aci
dental de dados, ou seja, assegura que as alterações nos
dados sejam detectáveis.
Um mecanismo de segurança amplamente usado para
produzir o código de verificação de integridade é o(a)','{"A": "resumo de mensagem", "B": "certificado digital", "C": "envelope digital", "D": "cifragem simétrica", "E": "senha de uso único"}'::jsonb,'A','A alternativa A é a correta: “resumo de mensagem”. Tema: Ética e compliance (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Políticas públicas','Em artigo publicado na Revista da Universidade de São
Paulo, uma professora de Direito Constitucional e Direitos
Humanos sustenta:
Faz-se necessário combinar a proibição da discrimina
ção com políticas compensatórias que acelerem a igual
dade como processo. Isto é, para assegurar a igualda
de não basta apenas proibir a discriminação mediante
legislação repressiva. São essenciais as estratégias
promocionais capazes de estimular a inserção e inclu
são de grupos socialmente vulneráveis nos espaços
sociais.[...] Enquanto a igualdade pressupõe formas
de inclusão social, a discriminação implica a violenta
exclusão e a intolerância à diferença e à diversidade.
O que se percebe é que a proibição da exclusão, em
si mesma, não resulta automaticamente na inclusão.
Logo, não é suficiente proibir a exclusão quando o que
se pretende é garantir a igualdade de fato, com a efeti
va inclusão social de grupos que sofreram e sofrem um
consistente padrão de violência e discriminação. Nesse
sentido, como poderoso instrumento de inclusão social,
situam-se as ações afirmativas.
PIOVESAN, Flávia. Ações afirmativas e direitos humanos. Revista
USP, São Paulo, n.69, p. 40, março/maio 2006.
Considerando-se o texto anterior e de acordo com o Es
tatuto da Igualdade Racial (Lei no 12.288, de 2010), as
chamadas ações afirmativas','{"A": "implementam determinações governamentais que fa vorecem grupos economicamente vulnerabilizados, cujos efeitos pretendidos são a intensificação de desi gualdades econômicas e a exclusão social.", "B": "são programas e medidas especiais adotados pelo Estado e pela iniciativa privada para a correção das desigualdades (raciais, inclusive) e para a promoção da igualdade de oportunidades.", "C": "obstaculizam o desenvolvimento do país, na medida em que favorecem a diferença racial, econômica e de gênero, entre outras, em detrimento do mérito e do esforço individual.", "D": "são políticas públicas que impedem o acesso univer sal a direitos e oportunidades, ferindo, assim, o prin cípio da igualdade entre cidadãos e promovendo a discriminação de grupos sociais.", "E": "visam à penalização da discriminação racial, sem, contudo, estarem associadas à garantia da igualdade de fato, não constituindo, dessa forma, instrumentos efetivos de inclusão social."}'::jsonb,'B','A alternativa B é a correta: “são programas e medidas especiais adotados pelo Estado e pela iniciativa privada para a correção das desigualdades (raciais, inclusive) e para a promoção da igualdade de oportunidades.”. Tema: Políticas públicas (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Geografia do Brasil','Há quase 5 anos, a cão-guia golden retriever Mellie e o
mineiro Thiago Felipe Diniz Figueiredo, 37, são compa
nheiros inseparáveis. Com direito a crachá e uniforme,
Mellie acompanha o tutor, assessor de TI na Diretoria
de Tecnologia do BB (Ditec/BB), nas tarefas diárias. O
funcionário é deficiente visual e a cão-guia passou a ser
fundamental em sua vida. [...] Mellie é norte-americana
e Thiago foi buscá-la em Ohio, nos Estados Unidos [...]
em 2017. [...] Thiago ficou três semanas nas terras do
Tio Sam, passando por treinamentos junto com o ani
mal. Apesar de extremamente dócil, Mellie não é consi
derada um pet e, por isso, há recomendações especí
ficas que devem ser seguidas não só por Thiago, mas
por todos que cruzam com a dupla pelos corredores do
banco. “Não se deve mexer com o cachorro quando ele
estiver em trabalho. Não oferecer comida, não pegar na
guia são algumas das orientações”, explica o bancário.
RODRIGUES, M. Conheça Mellie, cão-guia que “trabalha” no
Banco do Brasil em Brasília. Metrópoles, Distrito Federal, 10 dez.
2021. Disponível em: https://www.metropoles.com/distrito-federal/
conheca-mellie-cao-guia-que-trabalha-no-banco-do-brasil-em
-brasilia. Acesso em: 31 jan. 2025. Adaptado.
Conforme apresentado na matéria anterior e de acordo
com o Decreto no 5.904, de 2006, a presença de cão-guia
para auxílio de deficientes visuais','{"A": "é direito da pessoa com deficiência, de maneira que impedir ou dificultar seu ingresso ou permanência em locais públicos ou privados de uso coletivo pode incor rer em pagamento de multa.", "B": "é direito da pessoa com deficiência, porém pode incor rer em pagamento de taxa extra ou ingresso, quando aplicável, a ser acrescido do valor pago pela pessoa deficiente.", "C": "é de amplo direito em locais públicos (como ruas e praças), ainda que proibido em locais privados (como cinemas e centros esportivos).", "D": "está necessariamente vinculada ao uso de focinheira em locais públicos e privados de uso coletivo, para segurança do tutor e dos demais cidadãos.", "E": "é permitida, desde que o centro de treinamento do animal se localize em território nacional, sendo veda do o uso de cães treinados no exterior em função da barreira linguística."}'::jsonb,'A','A alternativa A é a correta: “é direito da pessoa com deficiência, de maneira que impedir ou dificultar seu ingresso ou permanência em locais públicos ou privados de uso coletivo pode incor rer em pagamento de multa.”. Tema: Geografia do Brasil (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Atualidades','Normas Regulamentadoras - NRs','Poucos setores da economia sofreram tantas inovações
quanto o setor bancário. Novos entrantes proporcionaram
um aumento de concorrência com instituições financeiras
tradicionais, o que só foi possível devido ao grande incre
mento tecnológico.
O aumento da participação desses novos entrantes ocor
reu porque','{"A": "o relaxamento das regulações do sistema financeiro fez com que diminuísse a necessidade de capital, fo cando no aumento da eficiência competitiva do setor.", "B": "os bancos tradicionais focaram sua atenção em pro dutos de intermediação financeira, desinteressando -se do mercado de pagamentos.", "C": "os novos entrantes eram menos expostos a riscos ci bernéticos, o que aumentou sua competitividade fren te aos bancos tradicionais.", "D": "os novos entrantes tinham uma propensão a risco me nor, tornando suas taxas mais atraentes e seus balan ços mais alavancados.", "E": "as novas tecnologias reduziram barreiras de entrada, permitindo que fintechs e outras empresas competis sem diretamente com bancos tradicionais ao oferecer serviços digitais com custos menores."}'::jsonb,'E','A alternativa E é a correta: “as novas tecnologias reduziram barreiras de entrada, permitindo que fintechs e outras empresas competis sem diretamente com bancos tradicionais ao oferecer serviços digitais com custos menores.”. Tema: Normas Regulamentadoras - NRs (Atualidades); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
