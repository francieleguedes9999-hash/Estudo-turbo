insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 3, opção espanhol): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Espanhol','Interpretação em espanhol','Texto para a questão:
Hoy, en cuestión de segundos uno es capaz de conocer la vida de un individuo o las actividades que lleva a cabo sin necesidad de contacto personal; las RRSS tienen la poderosa virtud de convocar concentraciones de gentes con idearios comunes y generar movimientos como la Primavera Árabe, por ejemplo.
Bajo ese parámetro, cualquier incidente puede ser inmediatamente reportado por grabación o filmación, por lo que a los aparatos celulares, más allá de su utilidad en términos de conversación, habria que calificarlos como “la guillotina del siglo XXI”.
Así es. Son éstos los que han pasado a convertirse en artefactos con cuyo uso se han develado conversaciones, acuerdos, negociados, chantajes y un sin fin de hechos que han dado curso a procesos de naturaleza legal e investigativa que han tumbado gobiernos, empresas, empresarios, políticos y que, incluso, ha servido en un caso reciente, para que un inocente recupere su libertad tras cuatro años de injusto encierro.
Disponível em: https:/elpotosi.net. Acesso em: 24. jun. 2021.

O texto trata da evolução inerente às funcionalidades de recursos tecnológicos. A expressão “la guillotina del siglo XXI” destaca que os celulares de hoje podem','{"A": "Oferecer recursos com funções múltiplas.", "B": "Reunir usuários com ideias semelhantes.", "C": "Divulgar informação instantânea.", "D": "Organizar movimentos sociais.", "E": "Assumir utilidade jurídica."}'::jsonb,'E','Alternativa E: Assumir utilidade jurídica. Leia o texto em espanhol, atento aos falsos cognatos, e relacione-o ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 1, opção espanhol): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Espanhol','Interpretação em espanhol','Se reunieron en un volumen todas las entrevistas
dadas por el poeta y dramaturgo Federico García Lorca.
Lorca concedió 133 entrevistas; leyéndolas se sabrá
qué estaba por detrás de la poética del escritor andaluz.
Sobre su obra declaró en una de ellas: “No he sido nunca
poeta de minoría. He tratado de poner en mis poemas
lo de todos los tiempos, lo permanente, lo humano.
A mí me ataca lo humano, es el elemento fundamental en
toda obra de arte”. Y en otra dijo: “Hoy no interesa más
que una problemática: lo social. La obra que no siga esa
dirección está condenada al fracaso, aunque sea muy
buena”. En su última entrevista, de junio de 1936, Lorca
se muestra profético: “Ni el poeta ni nadie tiene la clave y
el secreto del mundo. Quiero ser bueno. Sé que la poesía
eleva y creo firmemente que si hay un más allá tendré la
agradable sorpresa de encontrarme con él. Pero el dolor
del hombre y la injusticia constante que mana del mundo,
y mi propio cuerpo y mi propio pensamiento, me evitan
trasladar mi casa a las estrellas”
AYÉN, X. Retrato del poeta como “muchachón gitanazo”. Disponivel em: www.clarin.com.
Acesso em: 8 dez. 2017 (adaptado),
Esse trecho da resenha de um livro de entrevistas concedidas por Federico García Lorca tem por finalidade','{"A": "Ressaltar a atração do entrevistado por questões misticas.", "B": "Divulgar a comoção das elites com as obras do entrevistado.", "C": "Salientar o compromisso do entrevistado com as questões sociais.", "D": "Mostrar a atualidade das bras poéticas e teatrais do entrevistado.", "E": "Criticar o interesse do entrevistado por particularidades da vida humana."}'::jsonb,'C','Alternativa C: Salientar o compromisso do entrevistado com as questões sociais. Leia o texto em espanhol, atento aos falsos cognatos, e relacione-o ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 3, opção ingles): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Inglês','Interpretação em inglês','Texto para a questão:
Becoming
Back in the ancestral homeland of Michelle Obama,
black women were rarely granted the honorific Miss or
Mrs., but were addressed by their first name, or simply as
“gal” or “auntie” or worse. This so openly demeaned them
that many black women, long after they had left the South,
refused to answer if called by their first name. A mother
and father in 1970s Texas named their newborn “Miss” so
that white people would have no choice but to address their
daughter by that title. Black women were meant for the field
or the Kitchen, or for use as they saw fit. They were, by
definition, not ladies. The very idea of a black woman as
first lady of the land, well, that would have been unthinkable.
_Disponível em: www.nytimes.com Acesso em 28 dex. 2018 (adaptado)_

A crítica do livro de memórias de Michelle Obama, ex-primeira-dama dos EUA, aborda a história das relações humanas na cidade natal da autora. Nesse contexto, o uso  do vocábulo “unthinkable” ressalta que','{"A": "ascensão social era improvável.", "B": "A mudança de nome era impensável.", "C": "A origem do indivíduo era irrelevante.", "D": "O trabalho feminino era inimaginável.", "E": "O comportamento parental era irresponsável."}'::jsonb,'A','Alternativa A: ascensão social era improvável. Leia o texto em inglês e relacione as informações explícitas e implícitas ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 5, opção ingles): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Inglês','Interpretação em inglês','Texto para a questão:
Exterior: Between The Museums – Day
CELINE
Americans always think Europe is perfect. But such beauty and history can be really oppressive. It reduces the individual to nothing. It just reminds you all the time you are just a little speck in a long history, where in America you feel like you could be making history. That’s why I like Los Angeles because it is so…
JESSE
Ugly?
CELINE
No, I was going to say “neutral”. It’s like looking at a blank canvas. I think people go to places like Venice on their honeymoon to make sure they are not going to fight for the first two weeks of their marriage because they’ll be too busy looking around at all the beautiful things. That’s what people call a romantic place – somewhere where the prettiness will contain your primary violent instinct. A real good honeymoon spot would be like somewhere in New Jersey.
KRIZAN, K,; LINKLATER, R. Before Sunrise: screenplay.
New York: Vintage Books, 2005.

Considerando-se o olhar dos personagens, esse trecho do roteiro de um filme permite reconhecer que a avaliação sobre um lugar depende do(a)','{"A": "Beleza do próprio local.", "B": "Perspectiva do visitante.", "C": "Contexto histórico do local.", "D": "Tempo de permanência no local.", "E": "Finalidade da viagem do visitante."}'::jsonb,'B','Alternativa B: Perspectiva do visitante. Leia o texto em inglês e relacione as informações explícitas e implícitas ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 2, opção ingles): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Inglês','Interpretação em inglês','The British (serves 60 million)
Take some Picts, Celts and Silures
Anda let them settle,
Then overrun them with Roman conquerors.
Remove the Romans after approximateky 400 years
Add lots of Normam French to some
Angle, Saxons, Jutes and Vikings, then stir vigorously.
\[…\]
Sprinkle some fresh Indians, Malaysians, Bosnians,
Iraqis and Bangladeshis together with some
Afghans, Spanish, Turkish, Kurdish, Japanese
And Palestinians
Then add to the melting pot.
Leave the ingredients to simmer.
As they mix and blend allow theis languages to flourish
Binding them together with English.
Allow time to be cool.
Add some ulity, understanding, and respect for the future,
Serve with justicee
And enjoy.
Note: All the ingredients are equally important. Treating one ingredient better than another will leave a bitter unpleasant taste.
Warning: An unequal spread of spread of justice will damage the people and cause pais. Give justice and quality to all.
Disponível em: www.benjaminzephaniah.com
Acesso em: 12 dez. 2018 (fragmento)
Ao descrever o processo de formação da Inglaterra, o autor recorre a características de outro gênero textual para evidenciar','{"A": "riqueza da mistura cultural.", "B": "Um legado de origem geográfica.", "C": "Um impactto de natureza histórica.", "D": "Um problema de estratificação social.", "E": "A questão da intolerância linguística."}'::jsonb,'A','Alternativa A: riqueza da mistura cultural. Leia o texto em inglês e relacione as informações explícitas e implícitas ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2021,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2021 (aplicação regular, caderno azul; transcrição conferida no gabarito oficial, 1º dia, questão 1, opção ingles): https://download.inep.gov.br/enem/provas_e_gabaritos/2021_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2021_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Inglês','Interpretação em inglês','We are now a nation obsessed with the cult of celebrity. Celebrities have replaced the classic notion of the hero. But instead of being respected for talent, courage or intelligence, it is money, style and image the deciding factors in what commands respect. Image is evrything. Their image is painstakingly constructed by a multitude of different image consultants to carve out the most profitable celebrity they can. Then society is right behind them, believing in evrything that celebrity believes in.
Companies know that people will buy a product if a celebrity has too. It is as if the person buying the product feels that they now have some kind of connection with the celebrity and that some of their perceived happiness will now be passed onto the consumer. So to look at it one way, the cult of celebrity is really nothing more than a sophisticated marketing scheme. Celeebrities though cannot be blamed for all negative aspects of society. In reality society is to blame. We are the people who seemed to have lost the ability to think for ourselves. I suppose it’s easier to be told what to think, rather than challenging what we are told. The reason we are swamped by celebrity is because there is a demand for it.
Disponível em: www.pitlanemagazine.com
Acesso em: 7 dez.2017 (adaptado)
O texto, que aborda questões referentes ao tema do culto à cebebridade, tem o objetivo de','{"A": "Destacar os mérios das celebridades.", "B": "Criticar o consumismo das celebridades.", "C": "Ressaltar a necessidade de reflexão dos fãs.", "D": "Culpar as celebridades pela obsessão dos fãs.", "E": "Valoriar o marketing pessoal das celebridades."}'::jsonb,'C','Alternativa C: Ressaltar a necessidade de reflexão dos fãs. Leia o texto em inglês e relacione as informações explícitas e implícitas ao comando da questão.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
