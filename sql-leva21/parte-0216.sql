insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Professor - Língua Estrangeira Moderna: Inglês','CESGRANRIO','Fundação Osório - RJ',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/147295/cesgranrio-2026-fundacao-osorio-rj-professor-lingua-estrangeira-moderna-ingles-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas listadas; concurso homologado)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/147295/cesgranrio-2026-fundacao-osorio-rj-professor-lingua-estrangeira-moderna-ingles-gabarito.pdf','superior','Educação','Sudeste' from (values
('Inglês','Interpretação de texto em inglês','Considering Kumaravadivelu’s view, the statement that accurately describes the post-method approach is:','{"A": "It is a top-down pedagogical framework where expert theorists conceive professional knowledge that teachers, as consumers, then faithfully implement in their classrooms.", "B": "It is a three-dimensional system comprising the parameters of particularity, practicality, and possibility, designed to enable autonomous teacher-researchers to theorize from their own classroom practice and address socio-political realities.", "C": "It represents the scientific search for a universal and ahistorical best method that can be discoverable through objective analysis and applied to any educational context globally.", "D": "It is a prescriptive model of language instruction characterized by the rigid, linear classroom sequence of presentation, practice, and production to ensure linguistic accuracy.", "E": "It is an unconstrained eclectic approach that encourages teachers to freely select and combine the best parts of various existing methods based solely on their individual intuition."}'::jsonb,'B','A alternativa B é a correta: “It is a three-dimensional system comprising the parameters of particularity, practicality, and possibility, designed to enable autonomous teacher-researchers to theorize from their own classroom practice and address soci”. Tema: Interpretação de texto em inglês (Inglês); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Professor - Língua Portuguesa','CESGRANRIO','Fundação Osório - RJ',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/147296/cesgranrio-2026-fundacao-osorio-rj-professor-lingua-portuguesa-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas listadas; concurso homologado)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/147296/cesgranrio-2026-fundacao-osorio-rj-professor-lingua-portuguesa-gabarito.pdf','superior','Educação','Sudeste' from (values
('Português','Ética e compliance','Os textos VII e VIII constituem expressão do mesmo pro
jeto estético, o Romantismo.
Entre um e outro, porém, diverge a perspectiva da identi
dade nacional, uma vez que o primeiro texto','{"A": "versa sobre os dissabores vividos pelo eu lírico no exí lio em Portugal, enquanto o segundo debruça-se so bre a construção estética eurocêntrica dos indígenas.", "B": "se vale de uma descrição objetiva da terra natal do su jeito poético, enquanto o segundo preocupa-se com a denúncia da violência do processo civilizatório colo nial.", "C": "ilustra um nacionalismo ufano, enquanto o segundo pensa o país por meio de uma ótica de engajamento social influenciada pela poética hugoana.", "D": "foca na idealização típica da geração ultrarromântica, enquanto o segundo apresenta uma transição estéti ca voltada para as questões de um eu universal e co letivo.", "E": "adere ao escapismo onírico na representação da pá tria, enquanto o segundo reforça os dilemas do eu inspirados numa construção estética de ascendência bayroniana."}'::jsonb,'C','A alternativa C é a correta: “ilustra um nacionalismo ufano, enquanto o segundo pensa o país por meio de uma ótica de engajamento social influenciada pela poética hugoana.”. Tema: Ética e compliance (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Português','Ética e compliance','O protagonista da história narrada no poema não é nome
ado, conferindo-se, dessa forma, um caráter de indigên
cia ao personagem. Um outro índice estético presente no
poema auxiliaria estudantes da 3a série do ensino médio
a compreender essa construção imagética do “leiteiro”.
Trata-se do seguinte índice:','{"A": "omissão de conjunção conclusiva em “Há pouco leite no país, é preciso entregá-lo cedo.” (1a estrofe)", "B": "presença de antítese em “sai correndo e distribuindo/ leite bom para gente ruim.” (2a estrofe)", "C": "personificação do nome “corpo” em “E já que tem pressa, o corpo/ vai deixando à beira das casas” (3a estrofe)", "D": "especificação de dados pessoais em “morador da Rua Namur,/ empregado no entreposto,” (3a estrofe)", "E": "uso de orações subordinadas substantivas em “Se era noivo, se era virgem,/ se era alegre, se era bom,” (6a estrofe)"}'::jsonb,'E','A alternativa E é a correta: “uso de orações subordinadas substantivas em “Se era noivo, se era virgem,/ se era alegre, se era bom,” (6a estrofe)”. Tema: Ética e compliance (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Português','Normas Regulamentadoras - NRs','Texto-base: VEJA o santinho de Fernanda Torres que Wagner Moura levou ao Globo deOuro. Portal Metrópoles. Disponível em em: https://www.metropoles.
com/entretenimento/veja-o-santinho-de-fernanda-torres-que-wagner-moura-levou-ao-globo-de-ouro. Acesso em: 28 jan. 2026. Adaptado.

O santinho é um gênero textual de teor político e derivado da esfera religiosa. O Texto XVII foi distribuído entre a equipe
do filme O Agente Secreto (2025), de Kleber Mendonça Filho, na cerimônia de premiação do Globo de Ouro 2026.
Para a efetivação da produção de sentidos sobre esse texto, que principal princípio discursivo deve ser mobilizado pelo
estudante?','{"A": "lndexicalidade", "B": "Conhecimento prévio", "C": "Conhecimento sintático", "D": "Conhecimento lexical", "E": "Homonímia"}'::jsonb,'B','A alternativa B é a correta: “Conhecimento prévio”. Tema: Normas Regulamentadoras - NRs (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Português','Coesão e referência','Texto-base: Ainda estou aqui
Meu filho nasceu às 8h45. Me lembro e me lem
brarei de cada segundo do seu parto. Me lembro de
ver sua cabecinha saindo. De ele balançar os braci
nhos na luz. De eu chorar sem sair lágrimas. Ou de
sair lágrimas sem eu chorar. Duvido que me esque
cerei de algum detalhe desse dia milagroso. Existir é
passar de um estado para outro: tenho fome, como,
tenho frio, me agasalho, estou alegre, e agora triste,
e depois estarei alegre, penso e chego a conclusões,
me lembro de algo que me toca o coração, sinto um
cheiro que me lembra alguém, sinto um gosto que
me lembra um lugar, me emociono. Emocionar-se é
passar de um estado para o outro. Você vê um qua
dro hoje. Vê o quadro de novo daqui a dez anos, o
revê daqui a vinte, trinta, quarenta… É o mesmo qua
dro com a mesma moldura, na mesma parede do
mesmo museu, com a mesma luz, é você, mas cada
vez será visto de outra forma. Cada vez ele nos conta
uma história. O quadro não mudou. Já nós…
1
[...]
Se tudo é recriação de algo já inventado, nada é
invenção.
2
Sei que repetirei lá na frente o que narrei antes.
Este livro sobre memórias nasce assim. Histórias são
recuperadas. Umas puxam outras. As histórias vão e
voltam com mais detalhes e referências. Faço uma
releitura da vida da minha família. Reescrever o que
já escrevi.
3
Ainda vejo o facho, não quero me afastar. Exis
tem várias formas de contar a história sobre a memó
ria e a falta dela. Procurarei a fogueira no alto quando
o mar me puxar. Vou para voltar. Quem nadou em
mar aberto sabe: antes de lutar desesperadamente
contra a correnteza, é melhor deixar-se levar por ins
tantes; é preciso ter calma e coragem; a correnteza
enfraquece, então saímos fora.
4
PAIVA, Marcelo Rubens. Ainda estou aqui. Rio de Janeiro:
Alfagura, 2014. p. 27-9.

A língua varia com base em múltiplos fatores. Dessa for
ma, faz-se necessário substituir as noções de “certo” e
“errado” pelas de “adequado” ou “inadequado” a depen
der dos diferentes objetivos e contextos discursivos.
Em “Meu filho nasceu às 8h45. Me lembro e me lembra
rei de cada segundo do seu parto. Me lembro de ver sua
cabecinha saindo.” (parágrafo 1), a(o)','{"A": "uso do numeral indicativo de hora (8h 45) está ina dequado, tendo em vista ser preferível o registro por extenso, já que o nível de formalidade do texto é alto.", "B": "colocação do pronome oblíquo me está adequada, já que tanto o teor da obra quanto o gênero ao qual per tence a permitem.", "C": "flexão do verbo lembrarei está inadequada, uma vez que, em se tratando de memórias, o tempo conve niente seria o pretérito perfeito.", "D": "o substantivo cabecinha, no grau superlativo absolu to, está adequado, visto que o texto conta com um ponto de vista de ordem objetiva.", "E": "forma nominal do verbo sair está inadequada, haja vista que, no contexto, expressa ideia de futuro conti nuado."}'::jsonb,'B','A alternativa B é a correta: “colocação do pronome oblíquo me está adequada, já que tanto o teor da obra quanto o gênero ao qual per tence a permitem.”. Tema: Coesão e referência (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Português','Ética e compliance','Texto-base: O Santo Inquérito
BRANCA (Está de pé, muito excitada.)
Era o que eu já devia ter feito. Assino em branco que re
conheço todas as culpas de que me acusam ou venham
a acusar-me e pronto. Assim, talvez devolvam a vocês a
liberdade e a mim a luz do sol! (Sobe ao plano superior e
grita.) Guarda! Guarda!
AUGUSTO
Branca, por Deus, não faça isso! Por que terei então resis
tido a todas as torturas? Para quê?
BRANCA
Mas eu não quero que você sofra!
AUGUSTO
Mas alguém tem de sofrer!
BRANCA
Não por minha causa.
AUGUSTO
Por uma causa qualquer, grande ou pequena, alguém tem
que sofrer. Porque nem de tudo se pode abrir mão. Há
um mínimo de dignidade que o homem não pode nego
ciar, nem mesmo em troca da liberdade. Nem mesmo em
troca do sol.
BRANCA
Nem mesmo em troca do sol.
GUARDA (Entra.)
Que foi? Alguém chamou?
BRANCA (Hesita ainda um instante.)
Não, ninguém Chamou.
GOMES, Dias. O Santo Inquérito. Rio de Janeiro: Civilização
Brasileira, 1985. p. 66.

Que aspectos do gênero literário a que o Texto XV perten
ce devem ser adequadamente explorados em uma turma
de 1a série do ensino médio?','{"A": "Os diferentes pontos de vista do narrador em pers pectiva heterodiegética.", "B": "A predominância da função emotiva ou expressiva e da 1a pessoa do singular.", "C": "O perfil coletivo da personagem principal e a objetivi dade da linguagem.", "D": "O foco na ação das personagens e nas orientações se mióticas das rubricas.", "E": "A ambiência trágica da cena como determinante de uma narração particular."}'::jsonb,'D','A alternativa D é a correta: “O foco na ação das personagens e nas orientações se mióticas das rubricas.”. Tema: Ética e compliance (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Português','Interpretação de texto','Texto-base: Luísa Mahin
No século 19
Luísa Mahin nasceu
Com origem africana
Sua história aconteceu
E com incessante gana
Seu nome prevaleceu
Vinda da Costa da Mina
Afirmava ser princesa
Mas vendida como escrava
Teve na luta a certeza
Depois de alforriada
Demonstrou sua proeza.
Viveu como quituteira
E morou em Salvador
Usou com inteligência
Seus talentos de sabor
Pois usava o tabuleiro
De mensagens portador.
Nos quitutes que vendia
Ela neles enrolava
As mensagens escondidas
Que em árabe espalhava
Ajudando nos motins
Que também organizava.
[...]
Gostaria que Luísa
Fosse muito mais lembrada
Nas escolas brasileiras
Fosse sempre ali citada
É por isso que lutamos
Pra que seja memorada.
ARRAES, Jarid. Heroínas negras brasileiras em 15 cordéis.
São Paulo: Pólen, 2017. p. 87-92.

No livro Heroínas negras brasileiras em 15 cordéis, do
qual se extraiu o Texto III, Jarid Arraes empreende um
projeto literário de resgate da história de diferentes mu
lheres negras brasileiras apagadas pelo discurso oficial.
O trabalho com o cordel sobre Luísa Mahin mostra-se pro
dutivo com turmas de','{"A": "6o ano, explorando-se seus elementos fonéticos, sua origem popular e o papel social da literatura.", "B": "7o ano, debruçando-se sobre os recursos sintáticos alinhados à norma-padrão oral de origem popular.", "C": "8o ano, privilegiando-se o enfoque em sua estrutura morfossintática como base para apreensão da escrita -padrão.", "D": "9o ano, deslindando-se aspectos de progressão narra tiva e de alternância entre discurso direto e indireto.", "E": "1o série do ensino médio, destacando-se os efeitos de sentido gerados pelas sequências em versos livres."}'::jsonb,'A','A alternativa A é a correta: “6o ano, explorando-se seus elementos fonéticos, sua origem popular e o papel social da literatura.”. Tema: Interpretação de texto (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
