insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2023,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2023 (aplicação regular, 1º dia, questão 5, opção espanhol): https://download.inep.gov.br/enem/provas_e_gabaritos/2023_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2023_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Espanhol','Interpretação em espanhol','Texto para a questão:
Que quede claro
Cómo es posible que se cierren tantas bocas, tantos ojos, tantas puertas, muchas mentes ante un acto xenofóbico sin precedentes.
Presidentes, ministros, cancilleres, autoridades, responsables. ¿Quién pagará el daño causado a familiares? Por un loco del estrada sin modales. [...]
Se alejó de aquel lugar donde su color era mucho más que su color, era su raza. Persiguiendo un sueño que desapareció, que se fusionó y terminó en una pesadilla. [...]
Déjame que te cuente esta historia que sucedió en el metro de Barcelona, cuando aquella mañana la injusticia y xenofobia se juntaron de la mano, protagonizando una de las más feas escenas de racismo.
En aquel vagón viajaba un ángel de color diferente, en su camino se interpuso aquel inconsciente, que aún sabiendo lo que hacía, seguía hablando con su gente.
Le dio al ángel dos patadas en su cara, se rió de ella sin cambiar la mirada. Y aún anda suelto, aún anda suelto...
ORISHAS. In: Cosita buena. Delaware: Suerte Publishing LLC, 2008 (fragmento).

A letra da canção Que quede claro, da banda cubana Orishas, revela o(a)','{"A": "indignação diante do desrespeito à diversidade.", "B": "violência característica das grandes metrópoles.", "C": "preconceito da sociedade com relação ao misticismo.", "D": "descuido da população com os sonhos dos imigrantes.", "E": "falta de segurança existente no transporte público urbano. LINGUAGENS, CÓDIGOS E SUAS TECNOLOGIAS Questões de 06 a 45"}'::jsonb,'A','Alternativa A: indignação diante do desrespeito à diversidade. Leia o texto em espanhol, atento aos falsos cognatos, e relacione-o ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2023,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2023 (aplicação regular, 1º dia, questão 4, opção ingles): https://download.inep.gov.br/enem/provas_e_gabaritos/2023_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2023_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Inglês','Interpretação em inglês','Texto para a questão:
Spanglish
pues estoy creando Spanglish bi-cultural systems scientific lexicographical inter-textual integrations two expressions existentially wired two dominant languages continentally abrazándose in colloquial combate imperio spanglish emerges sobre territorio bi-lingual las novelas mexicanas mixing with radiorocknroll immigrant/migrant nasal mispronouncements hip-hop, street salsa, spanish pop standard english classroom with computer technicalities spanglish is literally perfect
LAVIERA, T. Benedición: The Complete Poetry of Tato Laviera.
Houston: Arte Público Press, 2014 (fragmento).

Nesse poema de Tato Laviera, o eu lírico destaca uma','{"A": "convergência linguístico-cultural.", "B": "característica histórico-cultural.", "C": "tendência estilístico-literária.", "D": "discriminação cultural.", "E": "censura musical."}'::jsonb,'A','Alternativa A: convergência linguístico-cultural. Leia o texto em inglês e relacione as informações explícitas e implícitas ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2023,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2023 (reaplicação/PPL, 1º dia, questão 3, opção ingles): https://download.inep.gov.br/enem/provas_e_gabaritos/2023_PV_reaplicacao_PPL_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2023_GB_reaplicacao_PPL_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Inglês','Interpretação em inglês','Texto para a questão:
Our physical alienation from India almost inevitably means that we will not be capable of reclaiming precisely the thing that was lost; that we will, in short, create fictions, not actual cities or villages, but invisible ones, imaginary homelands, Indias of the mind. […] It may be argued that the past is a country from which we have all emigrated […], but I suggest that the writer who is out-of-country and even out-of-language may experience this loss in an intensified form.
RUSHDIE, S. Imaginary Homelands. Londres: Vintage Books, 2010 (adaptado).

Nesse fragmento de texto, ao abordar a literatura anglo-indiana, o autor Salman Rushdie ressalta a relação entre criação literária e','{"A": "desejo de retorno à terra natal.", "B": "narrativas de espaços urbanos.", "C": "consequências da imigração de origem asiática.", "D": "invisibilidade de autores de literatura indiana.", "E": "distanciamento das raízes culturais."}'::jsonb,'E','Alternativa E: distanciamento das raízes culturais. Leia o texto em inglês e relacione as informações explícitas e implícitas ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2023,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2023 (reaplicação/PPL, 1º dia, questão 4, opção ingles): https://download.inep.gov.br/enem/provas_e_gabaritos/2023_PV_reaplicacao_PPL_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2023_GB_reaplicacao_PPL_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Inglês','Interpretação em inglês','we gave birth to a new generation, AmeRícan, broader than lost gold never touched, hidden inside the puerto rican mountains.
we gave birth to a new generation AmeRícan, it includes everything imaginable you-name-it-we-got-it society.
we gave birth to a new generation, AmeRícan salutes all folklores, european, indian, black, spanish and anything else compatible.
AmeRícan, yes, for now, for i love this, my second land, and i dream to take the accent from the altercation, and be proud to call myself american, in the u.s. sense of the word, AmeRícan, America!
LAVIERA, T. Benedición: The Complete Poetry of Tato Laviera.
Houston: Arte Público Press, 2014 (fragmento).
Nos versos desse poema, o eu lírico adota um tom de','{"A": "objeção aos costumes de uma geração.", "B": "crítica à política monetária.", "C": "celebração de uma identidade plural.", "D": "homenagem à sociedade americana.", "E": "exaltação da geografia porto-riquenha."}'::jsonb,'C','Alternativa C: celebração de uma identidade plural. Leia o texto em inglês e relacione as informações explícitas e implícitas ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2023,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2023 (reaplicação/PPL, 1º dia, questão 2, opção ingles): https://download.inep.gov.br/enem/provas_e_gabaritos/2023_PV_reaplicacao_PPL_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2023_GB_reaplicacao_PPL_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Inglês','Interpretação em inglês','Texto para a questão:
“We won’t ruin Mars. It’s too big and too good.” said
the captain.
“You think not? We Earth Men have a talent for ruining
big, beautiful things. The only reason we didn’t set up hot-dog
stands in the midst of the Egyptian temple of Karnak is
because it was out of the way and served no large commercial
purpose. And Egypt is a small part of Earth. But here, this
whole thing is ancient and different, and we have to set down
somewhere and start fouling it up. We’ll call the canal the
Rockefeller Canal and the mountain King George Mountain
and the sea the Dupont Sea, and there’ll be Roosevelt and
Lincoln and Coolidge cities, and it won’t ever be right, when
there are the proper names for these places.”
BRADBURY, R. And the Moon Be Still as Bright. In: The
Martian Chronicles. Londres: Harper Collins, 2014.

Nesse fragmento de um conto do autor Ray Bradbury, o personagem revela ao capitão','{"A": "sua dúvida sobre a preservação de lugares antigos.", "B": "seu entusiasmo com a descoberta de um território.", "C": "sua curiosidade sobre o desenvolvimento do Egito.", "D": "sua indiferença com o crescimento dos espaços urbanos.", "E": "sua preocupação com a exploração de um planeta."}'::jsonb,'E','Alternativa E: sua preocupação com a exploração de um planeta. Leia o texto em inglês e relacione as informações explícitas e implícitas ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2023,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2023 (aplicação regular, 1º dia, questão 2, opção ingles): https://download.inep.gov.br/enem/provas_e_gabaritos/2023_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2023_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Inglês','Interpretação em inglês','Texto para a questão:
No man is an island, Entire of itself; Every man is a piece of the continent, A part of the main. [...] Any man’s death diminishes me, Because I am involved in mankind.
DONNE, J. The Works of John Donne. Londres: John W. Parker, 1839 (fragmento).

Nesse poema, a expressão “ No man is an island ” ressalta o(a)','{"A": "medo da morte.", "B": "ideia de conexão.", "C": "conceito de solidão.", "D": "risco de devastação.", "E": "necessidade de empatia."}'::jsonb,'B','Alternativa B: ideia de conexão. Leia o texto em inglês e relacione as informações explícitas e implícitas ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2023,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2023 (aplicação regular, 1º dia, questão 31): https://download.inep.gov.br/enem/provas_e_gabaritos/2023_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2023_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Literatura','Poesia e linguagem poética','Migalhas Entre a toalha branca e um bule de café seria inapropriado dizer eu não te amo mais. Era necessário algo mais solene, um jardim japonês para as perdas pensadas, um noturno de tempestade para arrebentar de dor, uma praia de pedras para chorar em silêncio, uma cama alta para o incenso da despedida, uma janela dando para o abismo. No entanto você abaixa os olhos e recolhe lentamente as migalhas de pão sobre a mesa posta para dois.
MARQUES, A. M. A vida submarina. São Paulo: Cia. das Letras, 2021.
Nesse poema, a representação do sentimento amoroso recupera a tradição lírica, mas se ajusta à visão contemporânea ao','{"A": "invocar o interlocutor para uma tomada de posição.", "B": "questionar a validade do envolvimento romântico.", "C": "diluir em banalidade a comoção de um amor frustrado.", "D": "transformar em paz as emoções conflituosas do casal.", "E": "condicionar a existência da paixão a espaços idealizados."}'::jsonb,'C','Alternativa C: diluir em banalidade a comoção de um amor frustrado. Na poesia, o sentido nasce das imagens e do ritmo dos versos, e não só do tema declarado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2023,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2023 (aplicação regular, 1º dia, questão 13): https://download.inep.gov.br/enem/provas_e_gabaritos/2023_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2023_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Literatura','Poesia e linguagem poética','Texto para a questão:
Girassol da madrugada
Teu dedo curioso me segue lento no rosto Os sulcos, as sombras machucadas por onde a
[vida passou. Que silêncio, prenda minha... Que desvio triunfal
[da verdade, Que círculos vagarosos na lagoa em que uma asa
[gratuita roçou...
Tive quatro amores eternos... O primeiro era moça donzela, O segundo... eclipse, boi que fala, cataclisma, O terceiro era a rica senhora, O quarto és tu... E eu afinal me repousei dos
[meus cuidados
ANDRADE, M. Poesias completas. Rio de Janeiro: Nova Fronteira, 2013 (fragmento).

Perante o outro, o eu lírico revela, na força das memórias evocadas, a','{"A": "vergonha das marcas provocadas pela passagem do tempo.", "B": "indecisão em face das possibilidades afetivas do presente.", "C": "serenidade sedimentada pela entrega pacífica ao desejo.", "D": "frustração causada pela vontade de retorno ao passado.", "E": "disponibilidade para a exploração do prazer efêmero."}'::jsonb,'C','Alternativa C: serenidade sedimentada pela entrega pacífica ao desejo. Na poesia, o sentido nasce das imagens e do ritmo dos versos, e não só do tema declarado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
