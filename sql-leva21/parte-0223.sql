insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Professor - Música','CESGRANRIO','Fundação Osório - RJ',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/147298/cesgranrio-2026-fundacao-osorio-rj-professor-musica-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas listadas; concurso homologado)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/147298/cesgranrio-2026-fundacao-osorio-rj-professor-musica-gabarito.pdf','superior','Educação','Sudeste' from (values
('Música','Artes e cultura','Em um coral, o regente propõe que uma parte da música Canção da Partida, de Dorival Caymmi, representada pela melo
dia a seguir, seja cantada em solo. Há no coral cinco naipes: baixos, barítonos, tenores, contraltos e sopranos.
De acordo com a extensão média de cada uma dessas vozes e considerando-se suas respectivas tessituras, de qual naipe
deve ser o solista para cantar essa melodia?','{"A": "Baixo", "B": "Barítono", "C": "Contralto", "D": "Soprano", "E": "Tenor"}'::jsonb,'E','A alternativa E é a correta: “Tenor”. Tema: Artes e cultura (Música); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Música','Meios de pagamento','O choro é um dos mais originais estilos da nossa música,
principalmente instrumental, cuja origem remonta o sé
culo XIX. Nascido no Rio de Janeiro, o choro ganhou forte
expressão nacional, tornando-se um símbolo da cultura
brasileira.
Entre seus artistas representantes, o compositor e flau
tista, que é considerado o pai desse gênero, tendo entre
suas composições “Flor Amorosa”, foi','{"A": "Altamiro Carrilho", "B": "Cláudio Camunguelo", "C": "Joaquim Callado", "D": "Patápio Silva", "E": "Pixinguinha"}'::jsonb,'C','A alternativa C é a correta: “Joaquim Callado”. Tema: Meios de pagamento (Música); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Professor - Pedagogia','CESGRANRIO','Fundação Osório - RJ',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/147299/cesgranrio-2026-fundacao-osorio-rj-professor-pedagogia-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas listadas; concurso homologado)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/147299/cesgranrio-2026-fundacao-osorio-rj-professor-pedagogia-gabarito.pdf','superior','Educação','Sudeste' from (values
('Pedagogia','Didática e prática pedagógica','Considere as informações sobre a Reforma Pereira Passos (1902-1906).
No começo do século XX, o Rio de Janeiro, apesar de sua deslumbrante paisagem natural, era em muitos aspectos
um lugar difícil para se viver. Inspirada no plano de remodelação de Paris executado pelo barão Haussmann ainda no
século XIX, a reforma conduzida pelo prefeito Pereira Passos transformou radicalmente a fisionomia do Centro do Rio.
Rodrigues Alves, então presidente da República, fez dessa renovação urbana vitrine de seu programa de governo. Em
poucos anos, uma nova metrópole nasceria dos escombros da velha cidade. Edifícios suntuosos e de arquitetura varia
da surgiram para ornamentar as novas avenidas.
Disponível em: https://oswaldocruz.fiocruz.br/index.php/biografia/trajetoria-cientifica/na-diretoria-geral-de-saude-publica/
reforma-pereira-passos. Acesso em: 15 jan. 2026. Adaptado.
O logradouro público que se tornou, então, o grande símbolo dessa reforma foi a Avenida','{"A": "Presidente Vargas, facilitando o trânsito na área central.", "B": "Atlântica, acolhendo imóveis residenciais de alto padrão.", "C": "Brasil, ampliando a interação entre o Centro e o subúrbio.", "D": "Central, renomeada Rio Branco, modernizando a capital do país.", "E": "Rodrigues Alves, escoando as mercadorias que chegavam ao porto."}'::jsonb,'D','A alternativa D é a correta: “Central, renomeada Rio Branco, modernizando a capital do país.”. Tema: Didática e prática pedagógica (Pedagogia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Pedagogia','Didática e prática pedagógica','Considere o diálogo a seguir.
Antonio: [...] No ensino esqueceram-se das pergun
tas, tanto o professor como o aluno esqueceram-nas,
e no meu entender todo conhecimento começa pela
pergunta. [...]
Paulo: [...] Creio que a repressão à pergunta é uma
dimensão apenas da repressão maior – a repressão
ao ser inteiro, à sua expressividade em suas relações
no mundo e com o mundo.
FREIRE, Paulo; FAUNDEZ, Antonio. Por uma pedagogia da
pergunta. 8. ed. Rio de Janeiro/São Paulo: Paz e Terra, 2017.
p.67-68. Adaptado.
Nesse contexto, Paulo Freire e Antonio Faundez defen
dem que, nos processos de ensinar e de educar, os edu
cadores devem','{"A": "orientar a busca por respostas nos livros didáticos, nos quais os conhecimentos estão sistematizados para os educandos.", "B": "seguir os conteúdos programáticos, apresentando os conhecimentos paulatinamente aos educandos.", "C": "instigar a curiosidade epistemológica, porque toda construção de conhecimento é inseparável da pesqui sa e da descoberta.", "D": "selecionar as perguntas referentes a conteúdos que serão apresentados aos educandos em sala de aula.", "E": "reunir todas as informações que poderão gerar in quietudes sobre os conteúdos que transmitirão aos educandos."}'::jsonb,'C','A alternativa C é a correta: “instigar a curiosidade epistemológica, porque toda construção de conhecimento é inseparável da pesqui sa e da descoberta.”. Tema: Didática e prática pedagógica (Pedagogia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Pedagogia','Didática e prática pedagógica','P
Q
1
0
−1
Na reta numérica acima representada, estão marcados 2 pontos, P e Q, que correspondem a dois números racionais dis
tintos.
Sabendo-se que a diferença entre esses dois números é igual a 7
5 , dentre os números a seguir, aqueles que correspon
dem, respectivamente, a P e a Q são:','{"A": "−0 3 11 5 , e", "B": "1 12 5 e", "C": "−4 5 3 5 e", "D": "−0 7 2 1 , , e", "E": "−3 20 1 25 e ,"}'::jsonb,'E','A alternativa E é a correta: “−3 20 1 25 e ,”. Tema: Didática e prática pedagógica (Pedagogia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Pedagogia','Algoritmos e programação','Alfabetização e letramento matemáticos são processos distintos e complementares. A alfabetização matemática contem
pla a leitura e a escrita de números e símbolos, bem como o domínio de operações básicas. O letramento pressupõe o
entendimento e a aplicação do conhecimento adquirido na alfabetização matemática, ou seja, a efetivação social desse
conhecimento.
Considere as 3 atividades práticas a seguir, propostas para alunos de uma turma de 5o ano do Ensino Fundamental.
I - Comparar os preços de dois potes de geleia de mesma qualidade, um com 300g e o outro com 200g, e concluir qual
deles apresenta melhor preço (considerando o valor cobrado por 1 kg de geleia em cada caso).
II - Efetuar a multiplicação de dois números naturais, cada um formado por três dígitos, utilizando o algoritmo da multi
plicação.
III - Calcular as quantidades dos ingredientes necessários para fazer um bolo que sirva a 20 pessoas, tendo como base
uma receita de bolo para servir 8 pessoas.
As atividades apresentadas correspondem, respectivamente, a:
I
II
III','{"A": "Alfabetização Letramento Alfabetização", "B": "Alfabetização Alfabetização Letramento", "C": "Letramento Alfabetização Letramento", "D": "Letramento Alfabetização Alfabetização", "E": "Letramento Letramento Alfabetização"}'::jsonb,'C','A alternativa C é a correta: “Letramento Alfabetização Letramento”. Tema: Algoritmos e programação (Pedagogia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Pedagogia','Didática e prática pedagógica','Uma professora deseja forrar um mural retangular com cartolina. Para cobrir o mural completamente, ela dispõe de
folhas de cartolina quadradas e idênticas. A seguir, há um esquema que representa o mural com 9 folhas de cartolina já
colocadas.
L
L
4 L
5 L
Considerando-se as medidas do mural apresentadas no esquema, a quantidade de folhas necessária para forrar comple
tamente a área hachurada é','{"A": "8", "B": "11", "C": "12", "D": "15", "E": "20"}'::jsonb,'B','A alternativa B é a correta: “11”. Tema: Didática e prática pedagógica (Pedagogia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Pedagogia','Normas Regulamentadoras - NRs','Uma cadeia alimentar (ou cadeia trófica) retrata a sequên
cia linear da transferência de matéria e energia entre orga
nismos de um ecossistema.
Dentre os integrantes dessas sequências, há os produto
res, base de todas as cadeias alimentares, pois têm como
característica comum a','{"A": "geração de frutos que alimentarão os consumidores primários, secundários, terciários e decompositores.", "B": "capacidade de converter em energia química outras fontes de energia, adicionando-a ao ecossistema.", "C": "produção de todos os fatores abióticos necessários e suficientes para sustentar todos os indivíduos perten centes ao ecossistema.", "D": "atuação como principais responsáveis pela reciclagem da matéria orgânica do ecossistema, devolvendo nu trientes ao solo.", "E": "capacidade de receber energia e matéria orgânica de todos os outros níveis tróficos, redistribuindo a ener gia presente no ecossistema."}'::jsonb,'B','A alternativa B é a correta: “capacidade de converter em energia química outras fontes de energia, adicionando-a ao ecossistema.”. Tema: Normas Regulamentadoras - NRs (Pedagogia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Pedagogia','Ética e compliance','O Texto II é a narrativa integral do livro Dandara, a guer
reira de Palmares, da escritora Janaína Oliveira.
Com vistas à formação do leitor literário nos Anos Iniciais
do Ensino Fundamental, que critérios justificam ade
quadamente a seleção dessa obra para turmas de 2o e
3o anos?','{"A": "Narração em perspectiva monológica; reflexão crítica acerca da história do povo negro; uso de linguagem denotativa.", "B": "Construção de arco narrativo coerente; dimensão ético-estética; possibilidade de trabalhos interdisci plinares.", "C": "Diversidade cultural; perspectiva de ampliação do re pertório linguístico; reiteração de discurso direto.", "D": "Exploração de recursos expressivos; substituição de obras clássicas; previsibilidade da curva narrativa.", "E": "Respeito à norma culta da língua; expectativa de en tretenimento; construção de personagens planas."}'::jsonb,'B','A alternativa B é a correta: “Construção de arco narrativo coerente; dimensão ético-estética; possibilidade de trabalhos interdisci plinares.”. Tema: Ética e compliance (Pedagogia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Pedagogia','Didática e prática pedagógica','No Texto I, Paulo Freire tece uma sutil crítica à ideia de
“escolarização”: “Primeiro, a ‘leitura’ do mundo, do pe
queno mundo em que me movia; depois, a leitura da pa
lavra que nem sempre, ao longo de minha escolarização,
foi a leitura da ‘palavramundo’.” (parágrafo 2)
De acordo com o pressuposto defendido pelo educador,
que atividade de leitura literária seria adequada ao con
ceito de “palavramundo” nos Anos Iniciais do Ensino Fun
damental?','{"A": "Contação de histórias sucedida de exercícios de recu peração do enredo da narrativa.", "B": "Construção de listas de sinônimos para palavras de di fícil compreensão nos textos.", "C": "Análise das partes estruturais de palavras seleciona das a partir de critério fônico.", "D": "Rodas de leitura mediadas pelo docente e seguidas de atividades de retextualização.", "E": "Leitura prévia com a família para aferição dos fatos principais da história na escola."}'::jsonb,'D','A alternativa D é a correta: “Rodas de leitura mediadas pelo docente e seguidas de atividades de retextualização.”. Tema: Didática e prática pedagógica (Pedagogia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
