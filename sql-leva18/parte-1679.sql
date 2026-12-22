insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2020,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2020 (reaplicação/PPL, 1º dia, questão 12): https://download.inep.gov.br/enem/provas_e_gabaritos/2020_PV_reaplicacao_PPL_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2020_GB_reaplicacao_PPL_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Interpretação de texto','Como ocorrem os eclipses solares? Quando a Lua passa exatamente entre a Terra e o Sol, o astro que ilumina nosso planeta some por alguns minutos. O espetáculo só ocorre durante a lua nova e apenas nas ocasiões em que a sombra projetada pelo satélite atinge algum ponto da superfície do planeta. Aliás, é o tamanho dessa sombra que vai determinar se o desaparecimento do astro será total, parcial ou anular. Geralmente, ocorrem ao menos dois eclipses solares por ano. Um eclipse solar é uma excelente oportunidade para estudar melhor o Sol.
Disponível em: https://mundoestranho.abril.com.br. Acesso em: 21 ago. 2017 (adaptado).
Nesse texto, a palavra “aliás” cumpre a função de','{"A": "promover uma conclusão de ideias valendo-se das informações da frase anterior.", "B": "indicar uma mudança de assunto e de foco no tema desenvolvido.", "C": "conectar a informação da frase anterior com a da posterior.", "D": "conferir um caráter mais coloquial à reportagem.", "E": "salientar a negação expressa na frase posterior."}'::jsonb,'C','Alternativa C: conectar a informação da frase anterior com a da posterior. A resposta deve estar sustentada pelo texto-base, sem extrapolar o que ele afirma.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2020,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2020 (reaplicação/PPL, 1º dia, questão 40): https://download.inep.gov.br/enem/provas_e_gabaritos/2020_PV_reaplicacao_PPL_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2020_GB_reaplicacao_PPL_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Funções da linguagem','Texto para a questão:
As cartas de amor
deveriam ser fechadas com a língua. Beijadas antes de enviadas. Sopradas. Respiradas. O esforço do pulmão capturado pelo envelope, a letra tremendo como uma pálpebra. Não a cola isenta, neutra, mas a espuma, a gentileza, a gripe, o contágio. Porque a saliva acalma um machucado. As cartas de amor deveriam ser abertas com os dentes.
CARPINEJAR, F. Como no céu. Rio de Janeiro: Bertrand Russel, 2005.

No texto predomina a função poética da linguagem, pois ele registra uma visão imaginária e singularizada de mundo, construída por meio do trabalho estético da linguagem. A função conativa também contribui para esse trabalho na medida em que o enunciador procura','{"A": "influenciar o leitor em relação aos sentimentos provocados por uma carta de amor, por meio de opiniões pessoais.", "B": "definir com objetividade o sentimento amoroso e a importância das cartas de amor.", "C": "alertar para consequências perigosas advindas de mensagens amorosas.", "D": "esclarecer como devem ser escritas as mensagens sentimentais nas cartas de amor.", "E": "produzir uma visão ficcional do sentimento amoroso presente em cartas de amor."}'::jsonb,'A','Alternativa A: influenciar o leitor em relação aos sentimentos provocados por uma carta de amor, por meio de opiniões pessoais. A função predominante depende do foco: emissor, receptor, mensagem, código, canal ou contexto.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2020,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2020 (reaplicação/PPL, 1º dia, questão 11): https://download.inep.gov.br/enem/provas_e_gabaritos/2020_PV_reaplicacao_PPL_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2020_GB_reaplicacao_PPL_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Interpretação de texto','Brasil tem quase 3 mil lixões ou aterros irregulares,
diz levantamento
Apesar da lei que acabou com lixões, vazadouros
funcionam normalmente.
O Brasil ainda despeja 30 milhões de toneladas de lixo por ano, de forma inadequada, expondo os cidadãos ao risco de doenças. E isso, apesar da lei que determinou o fim dos lixões. Corta, descasca, abre a embalagem, joga fora os restos, espreme, corta mais, descasca mais, abre outra embalagem. Quantas vezes essas cenas se repetem por dia em milhões de lares brasileiros?
Disponível em: http://g1.globo.com. Acesso em: 11 dez. 2017.
O recurso linguístico que interrompe o fluxo argumentativo para incluir o leitor na problemática do texto é a','{"A": "apresentação de dados estatísticos imprecisos sobre os lixões.", "B": "descrição de ambientes destruídos pelos descartes incorretos.", "C": "enumeração de atividades ilustrativas de ações cotidianas.", "D": "discussão das leis sobre a redução dos lixões nas cidades.", "E": "explicitação dos riscos de doenças via contaminação."}'::jsonb,'C','Alternativa C: enumeração de atividades ilustrativas de ações cotidianas. A resposta deve estar sustentada pelo texto-base, sem extrapolar o que ele afirma.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2020,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2020 (aplicação regular, 1º dia, questão 29): https://download.inep.gov.br/enem/provas_e_gabaritos/2020_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2020_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Interpretação de texto','Seu delegado
Eu sou viúvo e tenho um filho homem
Arrumei uma viúva e fui me casar
A minha sogra era muito teimosa Com o meu filho foi se matrimoniar Desse matrimônio nasceu um garoto Desde esse dia que eu ando é louco Esse garoto é filho do meu filho E o filho da minha sogra é irmão da minha mulher Ele é meu neto e eu sou cunhado dele A minha nora é minha sogra Meu filho meu sogro é Nessa confusão já nem sei quem sou Acaba esse garoto sendo meu avô. TRIO FORROZÃO. Agitando a rapaziada. Rio de Janeiro: Natasha Records, 2009. Nessa letra da canção, a suposição do último verso sinaliza a intenção do autor de','{"A": "ironizar as relações familiares modernas.", "B": "reforçar o humor da situação representada.", "C": "expressar perplexidade em relação ao parente.", "D": "atribuir à criança a causa da dúvida existencial.", "E": "questionar os lugares predeterminados da família."}'::jsonb,'B','Alternativa B: reforçar o humor da situação representada. A resposta deve estar sustentada pelo texto-base, sem extrapolar o que ele afirma.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2020,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2020 (reaplicação/PPL, 1º dia, questão 19): https://download.inep.gov.br/enem/provas_e_gabaritos/2020_PV_reaplicacao_PPL_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2020_GB_reaplicacao_PPL_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Interpretação de texto','Mais de um terço da comida produzida no mundo
perde-se no caminho entre o produtor e o mercado,
ou em casa. Empresas e governos podem mudar essa
situação, com melhorias nos sistemas de distribuição e
oferta dos alimentos. Em casa, o consumidor pode ajudar
planejando as refeições, comprando só o necessário e
armazenando tudo corretamente. Ao evitar o desperdício,
você ainda economiza dinheiro.
Revista Quatro Rodas, maio 2013.
O texto aborda a necessidade de se promoverem,
coletivamente, mudanças de hábitos relacionados ao
consumo de alimentos. Uma estratégia para estimular a
adesão a essa ideia consiste em','{"A": "fazer referência a ações governamentais, em andamento, de combate ao desperdício de alimentos.", "B": "quantificar o desperdício ocorrido no campo como superior a um terço da produção mundial de alimentos.", "C": "utilizar a expressão figurada “perde-se no caminho” como referência ao desperdício de alimentos.", "D": "apontar uma vantagem financeira para o consumidor engajar-se em práticas de combate ao desperdício de alimentos.", "E": "recomendar medidas de distribuição mais eficazes com vistas à diminuição do desperdício de alimentos."}'::jsonb,'D','Alternativa D: apontar uma vantagem financeira para o consumidor engajar-se em práticas de combate ao desperdício de alimentos. A resposta deve estar sustentada pelo texto-base, sem extrapolar o que ele afirma.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2020,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2020 (aplicação regular, 1º dia, questão 19): https://download.inep.gov.br/enem/provas_e_gabaritos/2020_PV_impresso_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2020_GB_impresso_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Interpretação de texto','Senhor Juiz
O instrumento do “crime” que se arrola
Nesse processo de contravenção
Não é faca, revólver ou pistola,
Simplesmente, doutor, é um violão.
Será crime, afinal, será pecado,
Será delito de tão vis horrores,
Perambular na rua um desgraçado
Derramando nas praças suas dores?
Mande, pois, libertá-lo da agonia
(a consciência assim nos insinua)
Não sufoque o cantar que vem da rua,
Que vem da noite para saudar o dia.
É o apelo que aqui lhe dirigimos,
Na certeza do seu acolhimento
Juntada desta aos autos nós pedimos
E pedimos, enfim, deferimento.
Disponível em: www.migalhas.com.br.
Acesso em: 23 set. 2020 (adaptado).
Essa petição de habeas corpus, ao transgredir o rigor da linguagem jurídica,','{"A": "permite que a narrativa seja objetiva e repleta de sentidos denotativos.", "B": "mostra que o cordel explora termos próprios da esfera do direito.", "C": "demonstra que o jogo de linguagem proposto atenua a gravidade do delito.", "D": "exemplifica como o texto em forma de cordel compromete a solicitação pretendida.", "E": "esclarece que os termos “crime” e “processo de contravenção” são sinônimos."}'::jsonb,'C','Alternativa C: demonstra que o jogo de linguagem proposto atenua a gravidade do delito. A resposta deve estar sustentada pelo texto-base, sem extrapolar o que ele afirma.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2020,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2020 (reaplicação/PPL, 1º dia, questão 22): https://download.inep.gov.br/enem/provas_e_gabaritos/2020_PV_reaplicacao_PPL_D1_CD1.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2020_GB_reaplicacao_PPL_D1_CD1.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Português','Interpretação de texto','Texto para a questão:
Epitáfio Devia ter amado mais Ter chorado mais Ter visto o sol nascer Devia ter arriscado mais E até errado mais Ter feito o que eu queria fazer Queria ter aceitado As pessoas como elas são Cada um sabe a alegria E a dor que traz no coração [...]
Devia ter complicado menos Trabalhado menos Ter visto o sol se pôr Devia ter me importado menos Com problemas pequenos Ter morrido de amor
BRITTO, S. A melhor banda de todos os tempos da última semana.
Rio de Janeiro: Abril Music, 2001 (fragmento).

O gênero epitáfio, palavra que significa uma inscrição colocada sobre lápides, tem a função social de homenagear os mortos. Nesse texto, a apropriação desse gênero no título da letra da canção cria o efeito de','{"A": "destacar a importância de uma pessoa falecida.", "B": "expressar desejo de reversão de atitudes.", "C": "registrar as características pessoais.", "D": "homenagear as pessoas sepultadas.", "E": "sugerir notações para lápides."}'::jsonb,'B','Alternativa B: expressar desejo de reversão de atitudes. A resposta deve estar sustentada pelo texto-base, sem extrapolar o que ele afirma.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
