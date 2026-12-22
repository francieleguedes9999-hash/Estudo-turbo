insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Professor - Arte','CESGRANRIO','Fundação Osório - RJ',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/147290/cesgranrio-2026-fundacao-osorio-rj-professor-arte-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas listadas; concurso homologado)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/147290/cesgranrio-2026-fundacao-osorio-rj-professor-arte-gabarito.pdf','superior','Educação','Sudeste' from (values
('Português','Concordância nominal','A palavra destacada está empregada de acordo com as re
gras de concordância nominal da norma-padrão da Língua
Portuguesa em:','{"A": "As pesquisas para elaboração de novos softwares e as exigências para a eliminação de resultados absurdos e incorretos da IA estão sendo realizadas pelos analis tas atualmente.", "B": "A expansão dos institutos de pesquisa e o incentivo dessa ação pelos governos são desejadas permanen temente pela comunidade científica mundial.", "C": "Nos países em desenvolvimento, o investimento go vernamental em pesquisas de IA e a divulgação de no vas oportunidades de emprego são comparadas aos países desenvolvidos.", "D": "As leis para regulamentar as redes sociais no Brasil e os estudos científicos sobre os efeitos das telas sobre as crianças precisam ser implementadas urgente mente.", "E": "Informações falsas ou distorcidas e uso sistemático de mentiras e teorias da conspiração são empregadas por agentes maliciosos para influenciar a opinião pú blica sobre os mais diferentes temas."}'::jsonb,'A','A alternativa A é a correta: “As pesquisas para elaboração de novos softwares e as exigências para a eliminação de resultados absurdos e incorretos da IA estão sendo realizadas pelos analis tas atualmente.”. Tema: Concordância nominal (Português); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Professor - Biologia','CESGRANRIO','Fundação Osório - RJ',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/147291/cesgranrio-2026-fundacao-osorio-rj-professor-biologia-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas listadas; concurso homologado)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/147291/cesgranrio-2026-fundacao-osorio-rj-professor-biologia-gabarito.pdf','superior','Educação','Sudeste' from (values
('Biologia','Ética e compliance','As plantas precisam equilibrar a entrada de CO2 para fo
tossíntese com a perda de água por transpiração.
Quando elas estão em déficit hídrico severo, qual meca
nismo fisiológico predomina para promover o fechamen
to estomático?','{"A": "Aumento sustentado do turgor nas células-guarda.", "B": "Entrada de K+ nas células-guarda, com acúmulo osmótico.", "C": "Redução do CO2 e aumento da taxa fotossintética.", "D": "Elevação de Ca2+, que ativa a entrada de K+.", "E": "Sinalização por ABA, que induz a perda de água."}'::jsonb,'E','A alternativa E é a correta: “Sinalização por ABA, que induz a perda de água.”. Tema: Ética e compliance (Biologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Biologia','Biologia geral','Camada de ozônio em recuperação:
níveis de 1980 até 2050, diz ONU
A camada de ozônio está se recuperando e deve re
tornar aos níveis da década de 1980 até meados deste
século, conforme relatório da Organização Meteoro
lógica Mundial, ligada à ONU. O buraco sobre a Antár
tica está diminuindo, graças à cooperação internacio
nal e ao Protocolo de Montreal, que eliminou mais de
99% dos CFCs. A recuperação reduzirá riscos de saúde
e danos ambientais.
Disponível em: https://oglobo.globo.com/mundo/noticia
/2025/09/15/camada-de-ozonio-se-recuperara-totalmente
-nas-proximas-decadas-diz-boletim-da-onu.ghtml. Acesso
em: 8 jan. 2026.
A recuperação da camada de ozônio, conforme relatado
pela ONU, impactará diretamente a','{"A": "frequência de mutações no DNA de células da pele, reduzindo a incidência de melanoma.", "B": "intensidade do efeito estufa, alterando os padrões de precipitação global.", "C": "produção de ozônio troposférico, reduzindo os casos de problemas respiratórios.", "D": "acidificação dos oceanos, dissolvendo as estruturas calcáreas de crustáceos.", "E": "disponibilidade de radiação visível, estimulando o processo fotossintético."}'::jsonb,'A','A alternativa A é a correta: “frequência de mutações no DNA de células da pele, reduzindo a incidência de melanoma.”. Tema: Biologia geral (Biologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Biologia','Meio ambiente e sustentabilidade','Um professor de Biologia, visando trabalhar os conceitos de desenvolvimento sustentável e de economia circular com
turmas do ensino médio, coordena a implementação de um sistema de compostagem e horta comunitária na escola. O
projeto utiliza resíduos orgânicos da merenda escolar para a produção de adubo e envolve a participação ativa dos alunos
na manutenção e na distribuição dos alimentos excedentes para famílias em situação de vulnerabilidade no entorno da
escola.
Ao articular os benefícios ambientais com a economia de recursos para a instituição e com o apoio à comunidade, o profes
sor demonstra que a dimensão social desse projeto de sustentabilidade é prioritariamente alcançada quando a atividade','{"A": "reduz os custos operacionais da escola com a coleta de lixo e a compra de fertilizantes químicos.", "B": "fomenta a segurança alimentar e o engajamento comunitário através da partilha solidária da produção.", "C": "colabora com a redução da temperatura do microclima local por meio do aumento da cobertura vegetal no pátio.", "D": "leva à conscientização de que é necessário priorizar a mecanização dos processos agrícolas para garantir a máxima produtividade em menor tempo.", "E": "é voltada para a memorização das reações químicas do ciclo do nitrogênio que ocorrem nesse projeto, fornecendo aos alunos conhecimento para exames de proficiência."}'::jsonb,'B','A alternativa B é a correta: “fomenta a segurança alimentar e o engajamento comunitário através da partilha solidária da produção.”. Tema: Meio ambiente e sustentabilidade (Biologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Biologia','Assistência social - SUAS','Uma determinada luminária decorativa é composta por
dez lâmpadas (de mesmas características), conectadas
em série, e precisa estar conectada a uma rede elétrica
de 127 V para funcionar.
Desconsiderando-se a existência de qualquer defeito na
rede elétrica, se uma de suas lâmpadas for retirada, a lu
minária','{"A": "ficará piscando.", "B": "ficará com as lâmpadas apagadas.", "C": "funcionará com intensidade luminosa reduzida.", "D": "poderá funcionar ou não, dependendo de qual das lâmpadas for retirada.", "E": "funcionará com nove lâmpadas acesas, cada uma de las com intensidade maior que antes."}'::jsonb,'B','A alternativa B é a correta: “ficará com as lâmpadas apagadas.”. Tema: Assistência social - SUAS (Biologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Biologia','Engenharia civil','O metano é um gás que atua fortemente no agravamento
do efeito estufa. Ele é formado por moléculas que têm um
átomo de carbono e quatro átomos de hidrogênio (CH4).
Considerando-se a sua estrutura molecular e o tipo de li
gações entre seus átomos, o metano é um exemplo de
substância','{"A": "simples com ligações iônicas", "B": "simples com ligações covalentes", "C": "composta com ligações iônicas", "D": "composta com ligações covalentes", "E": "heterogênea com ligações covalentes"}'::jsonb,'D','A alternativa D é a correta: “composta com ligações covalentes”. Tema: Engenharia civil (Biologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Biologia','Química geral','Num estudo histológico, um pesquisador analisou o corte
de material biológico humano e identificou um epitélio
caracterizado por células de altura variável, mas todas
ancoradas na membrana basal. Os núcleos celulares apa
reciam em diferentes distâncias com relação à base do
tecido. Foi possível verificar, também, que havia cílios na
porção apical das células.
Considerando-se a classificação e a distribuição dos teci
dos epiteliais no organismo humano, o epitélio descrito
é típico','{"A": "da traqueia", "B": "da epiderme", "C": "do intestino delgado", "D": "dos ovários", "E": "dos testículos"}'::jsonb,'A','A alternativa A é a correta: “da traqueia”. Tema: Química geral (Biologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Biologia','Biologia geral','A taxonomia moderna busca formar grupos monofiléti
cos, ou seja, que incluam um ancestral comum e todos os
seus descendentes.
Nesse contexto, a classe Reptilia, na sua acepção clássica,
incluindo lagartos, serpentes e jacarés, mas excluindo as
aves, é considerada um grupo','{"A": "cladístico", "B": "holofilético", "C": "monofilético", "D": "parafilético", "E": "polifilético"}'::jsonb,'D','A alternativa D é a correta: “parafilético”. Tema: Biologia geral (Biologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Biologia','Engenharia civil','Considere os grupos Archaea, Bacteria e Eukarya.
Dentre as diferenças estruturais que sustentam a separa
ção desses grupos em Domínios, observam-se em:','{"A": "Archaea: lipídios de membrana com ligações éter; Bacteria: parede celular com peptidoglicano; Eukarya: núcleo e organelas.", "B": "Archaea: membrana nuclear; Bacteria: parede celular sem peptidoglicano; Eukarya: RNA ribossômico 16S.", "C": "Archaea: RNA circular; Bacteria: ribossomos 80S; Eukarya: membrana dupla no núcleo.", "D": "Archaea: mitocôndrias; Bacteria: ausência de ribossomos; Eukarya: vacúolos especializados.", "E": "Archaea: apenas organismos multicelulares; Bacteria: apenas organismos unicelulares; Eukarya: ausência de cloroplastos."}'::jsonb,'A','A alternativa A é a correta: “Archaea: lipídios de membrana com ligações éter; Bacteria: parede celular com peptidoglicano; Eukarya: núcleo e organelas.”. Tema: Engenharia civil (Biologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Biologia','Biologia geral','Um grupo de pesquisadores estuda duas espécies de
tentilhões, que habitam a mesma ilha: Geospiza fortis e
Geospiza fuliginosa. Ambas descendem de um ancestral
comum que colonizou a ilha há milhares de anos. Análi
ses mostram que G. fortis possui um bico grande e robus
to, especializado em quebrar sementes duras, enquanto
G. fuliginosa possui um bico pequeno e afiado, eficiente
para capturar pequenos insetos.
Esse cenário é um exemplo clássico de','{"A": "convergência adaptativa", "B": "especiação alopátrica", "C": "divergência adaptativa", "D": "coevolução de espécies", "E": "estabilização seletiva"}'::jsonb,'C','A alternativa C é a correta: “divergência adaptativa”. Tema: Biologia geral (Biologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
