insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 41): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Literatura','Poesia e linguagem poética','O pavão vermelho
Ora, a alegria, este pavão vermelho,
está morando em meu quintal agora,
Vem pousar como um sol em meu joelho
quando é estridente em meu quintal a aurora.
Clarim de lacre, este pavão vermelho
sobrepuja os pavões que estão lá fora.
É uma festa de púrpura. E o assemelho
a uma chama do lábaro da aurora.
É o próprio doge a se mirar no espelho.
E a cor vermelha chega a ser sonora
neste pavão pomposo e de chavelho.
Pavões lilases possui outrora.
Depois que amei este pavão vermelho,
os meus outros pavões foram-se embora.
COSTA, S. Poesia completa: Sosígenes Costa. Salvador: Conselho Estadual de Cultura, 2001.
Na construção do soneto, as cores representam um recurso poético que configura uma imagem com a qual o eu lírico','{"A": "Revela a intenção de isolar-se em seu espaço.", "B": "Simboliza a beleza e o esplendor da natureza.", "C": "Experimenta a fusão de percepções sensoriais.", "D": "Metaforiza a conquista de sua plena realização.", "E": "Expressa uma visão de mundo mística e espiritualizada."}'::jsonb,'D','Alternativa D: Metaforiza a conquista de sua plena realização. Na poesia, o sentido nasce das imagens e do ritmo dos versos, e não só do tema declarado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 40): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Literatura','Narrativa literária','Introdução a Alda
Dizem que ninguém mais a ama. Dizem que foi uma boa pessoa. Sua filha de doze anos não a visita nunca e talvez raramente se lembre dela. Puseram-na numa cidade triste de uniformes azuis e janelecos brancos, de onde não pôde mais sair. Lá, todos gritaram-lhe irritados, mal se aproximava, ou lhe batem, como se faz com sacos de areia para treinar os músculos.
Sei que para todos ela já não é, e ninguém lhe daria uma maçã cheirosa, bem vermelha. Mas não é verdade que alguém não a possa mais amar. Eu amo-a. Amo-a quando a vejo por trás das grades de um palácio, onde se refugiou princesa, chegada pelos caminhos da dor. Quando fora do reino sente o mundo de mil lanças, e selvagem prepara-se, posta no olhar. Amo-a quando criança brinca na areia sem medo. Uns pés descalços, uma mulher sem intenções. Cerecada de mundo, às vezes sofrendo-o ainda.
CANÇADO, M. L. O sofredor do ver. Belo Horizonte: Autêntica, 2015.
Ao descrever uma mulher internada em um hospital psiquiátrico, o narrador compõe um quadro que expressa sua percepção','{"A": "Irônica quanto aos efeitos do abandono familiar.", "B": "Resignada em face dos métodos terapêuticos em vigor.", "C": "Alimentada pela imersão lírica no espaço da segregação.", "D": "Inspirada pelo universo pouco conhecido da mente humana.", "E": "Demarcada por uma linguagem alinhada à busca da lucidez."}'::jsonb,'C','Alternativa C: Alimentada pela imersão lírica no espaço da segregação. Em texto narrativo, observe quem conta a história e como as personagens são construídas.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 35): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Literatura','Literatura brasileira e autores','Singular ocorrência
– Há ocorrências bem singulares. Está vendo aquela dama que vai entrando na igreja da Cruz? Parou agora no adro para dar uma esmola.
– De preto?
– Justamente; lá vai entrando; entrou.
– Não ponha mais na carta. Esse olhar está dizendo que a dama é uma recordação de outro tempo, e não há de ser muito tempo, a julgar pelo corpo: é moça de truz.
– Deve ter quarenta e seis anos.
– Ah, conservada. Vamos lá; deixe de olhar para o chão e conte-me tudo. Está viúva, naturalmente?
– Não.
– Bem; o marido ainda vive. É velho?
– Não é casada.
– Solteira?
– Assim, assim. Deve chamar-se hoje D. Maria de tal. Em 1860 florescia com o nome familiar de Marocas. Não era costureira, nem proprietária, nem mestra de meninas; vá excluindo as profissões e chegará lá. Morava na Rua do Sacramento. Já então era esbelta, e, seguramente, mais linda do que hoje; modos sérios, linguagem limpa.
ASSIS, M. Machado de Assis: seus 30 melhores contos.
Rio de Janeiro: Aguilar, 1961.
No diálogo, descortinam-se aspectos da condição da mulher em meados do século XIX. O ponto de vista dos personagens manifesta conceitos segundo os quais a mulher','{"A": "Encontra um modo de dignificar-se na prática da caridade.", "B": "Preserva a aparência jovem conforme seu estilo de vida.", "C": "Condiciona seu bem-estar à estabilidade do casamento.", "D": "Tem sua identidade e seu lugar referendados pelo homem.", "E": "Renuncia à sua participação no mercado de trabalho."}'::jsonb,'D','Alternativa D: Tem sua identidade e seu lugar referendados pelo homem. Relacione a obra ao contexto histórico e ao estilo do autor.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 26): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Literatura','Literatura brasileira e autores','Os velhos papéis, quando não são consumidos pelo fogo, às vezes acordam de seu sono para contar notícias do passado.
É assim que se descobre algo novo de um nome antigo, sobre o qual já se julgava saber tudo, como Machado de Assis.
Por exemplo, você provavelmente não sabe que o autor carioca, morto em 1908, escreveu uma letra do hino nacional em 1867 — e não poderia saber mesmo, porque os versos seguiam inéditos. Até hoje.
Essa letra acaba de ser descoberta, em um jornal antigo de Florianópolis, pelo pesquisador independente Felipe Rissato.
“Das florestas em que habito/ Solto um canto varonil:/ Em honra e glória de Pedro/ O gigante do Brasil”, diz o começo do hino, composto de sete estrofes em redondilhas maiores, ou seja, versos de sete sílabas poéticas. O trecho também é o refrão da música.
O Pedro mencionado é o imperador Dom Pedro II. O bruxo do Cosme Velho compôs a letra para o aniversário de 42 anos do monarca, em 2 de dezembro daquele ano — o hino seria apresentado naquele dia no teatro da cidade de Desterro, antigo nome de Florianópolis.
Disponível em: www.revistaprosaversoarte.com. Acesso em 4 dez. 2018 (adaptado).
Considerando-se as operações de retomada de informações do texto, há interdependência entre as expressões','{"A": "\"Os velho papéis\" e \"É assim\".", "B": "\"algo novo\" e \"sobre o qual.\"", "C": "\"um nome antiga\" e \"Por exemplo.\"", "D": "\"O gigante do Brasil\" e \"O Pedro mencionado.\"", "E": "\"o imperador Dom Pedro II\" e \"O bruxo do Cosme Velho\"."}'::jsonb,'D','Alternativa D: "O gigante do Brasil" e "O Pedro mencionado.". Relacione a obra ao contexto histórico e ao estilo do autor.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 11): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Artes e linguagens','Sinhá
Se a dona se banhou
Eu não estava lá
Por Deus Nosso Senhor
Eu não olhei Sinhá
Estava lá na roça
Sou de olhar ninguém
Não tenho mais cobiça
Nem enxergo bem
Para que me pôr no tronco
Para que me aleijar
Eu juro a vosmecê
Que nunca vi Sinhá
\[…\]
Por que talhar meu corpo
Eu não olhei Sinhá
Para que que vosmincê
Meus olhos vai furar
Eu choro em iorubá
Mas oro por Jesus
Para que que vassuncê
Me tira a luz.
CHICO BUARQUE; JOÃO BOSCO. Chico. Rio de Janeiro: Biscoito Fino, 2011 (fragmento).
No fragmento da letra da canção, o vocabulário empregado e a situação retratada são relevantes para o patrimônio linguístico e identitário do país, na medida em que','{"A": "Remetem à violência física e simbólica contra os povos escravizados.", "B": "Valorizam as influências da cultura africana sobre a música nacional.", "C": "Relativizam o sincretismo constitutivo das práticas religiosas brasileiras.", "D": "Narram os infortúnios da relação amorosa entre membros de classes sociais diferentes.", "E": "Problematizam as diferentes visões de mundo na sociedade durante o período colonial."}'::jsonb,'A','Alternativa A: Remetem à violência física e simbólica contra os povos escravizados. Nas artes, forma e conteúdo se combinam para produzir sentidos e efeitos no público.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 37): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Argumentação e persuasão','Comportamento geral
Você deve estampar sempre um ar de alegria
E dizer: tudo bem melhorado
Você deve rezar pelo bem do patrão
E esquecer que está desempregado
Você merece
Você merece
Tudo vai bem, tudo legal
Cerveja, samba, e amanhã, seu Zé
Se acabarem com teu carnaval
Você deve aprender a baixar a cabeça
E dizer sempre: muito obrigado
São palavras que ainda te deixam deixar
Por ser homem bem disciplinado
Deve pois só fazer pelo bem da nação
Tudo aquilo que for ordenado
Pra ganhar um fuscão no juízo final
E diploma de bem-comportado
GONZAGUINHA, Luiz Gonzaga Jr. Rio de Janeiro: Odeon, 1973 (fragmento).
Pela análise do tema e dos procedimentos argumentativos utilizados na letra da canção composta por Gonzaguinha na década de 1970, insere-se o objetivo de','{"A": "Ironizar a incorporação de ideias e atitudes conformistas.", "B": "Convencer o público sobre a importância dos deveres cívicos.", "C": "Relacionar o discurso religioso à resolução de problemas sociais.", "D": "Questionar o valor atribuído pela população às festas populares.", "E": "Defender uma postura coletiva indiferente aos valores dominantes."}'::jsonb,'A','Alternativa A: Ironizar a incorporação de ideias e atitudes conformistas. Em texto argumentativo, identifique a tese e os argumentos usados para sustentá-la.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 39): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Variação linguística','Falso moralista
Você condena o que a moçada anda fazendo
e não aceita o teatro de revista
arte moderna pra você não vale nada
e até vedete você diz não ser artista
Você se julga um tanto bom e até perfeito
Por qualquer coisa deita logo falação
Mas eu conheço bem o seu defeito
e não vou fazer segredo não
Você é visto toda sexta no Joá
e não é só no Carnaval que vai pros bailes se acabar
Fim de semana você deixa a companheira
e no bar com os amigos bebe bem a noite inteira
Segunda-feira chega na repartição
pede dispensa para ir ao oculista
e vai curar sua ressaca simplesmente
Você não passa de um falso moralista
NELSON SARGENTO. Sonho de um sambista. São Paulo: Eldorado, 1979.
As letras de samba normalmente se caracterizam por apresentarem marcas informais do uso da língua. Nessa letra de Nelson Sagento, são exemplos dessas marcas','{"A": "\"falação\" e \"pros bailes\".", "B": "\"você\" e \"teatro de revista\".", "C": "\"perfeito\" e \"Carnaval\".", "D": "''bebe bem\" e \"oculista\"", "E": "\"curar e \"falso moralista\"."}'::jsonb,'A','Alternativa A: "falação" e "pros bailes". A língua varia conforme região, grupo social e situação; variação não é erro.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
