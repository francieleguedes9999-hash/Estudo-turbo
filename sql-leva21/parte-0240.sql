insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Universitário - Museólogo','CESGRANRIO','Universidade do Estado de Mato Grosso (UNEMAT)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/105098/cesgranrio-2024-unemat-museologo-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 20/03/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/105098/cesgranrio-2024-unemat-museologo-gabarito.pdf','superior','Educação','Centro-Oeste' from (values
('Museologia','Normas Regulamentadoras - NRs','Um caso nos EUA é a colaboração no ‘steve.museum’,
que desde 2006 reúne um grupo de museus de arte
para avaliar a etiquetagem social e fortalecer a relação
entre as pessoas e as coleções dos museus. Inclui ins
tituições como o Guggenheim, o Metropolitan Museum
of New York e a Tate Modern.
[A etiquetagem social] é um conceito que se refere, es
pecificamente, à etiquetagem/catalogação pública em
um ambiente compartilhado e que leva, como resulta
do, a uma folksonomia, isto é, uma taxonomia feita por
pessoas.
Disponível em: DADUN: La participación de audiencias en muse
os de arte. Bibliografía general y estudio de caso del Museo de
Navarra (unav.edu). Acesso em: 23 nov. 2023.
No âmbito dos museus, a etiquetagem social é utilizada
como estratégia para','{"A": "cobrir a lacuna entre o conteúdo da documentação de coleções on-line e o conhecimento e a interpretação dos objetos pelos usuários, adicionando camadas e conectando termos a classificações institucionais.", "B": "garantir a responsabilidade permanente pelos objetos e pelos registros documentais associados.", "C": "garantir que a documentação de verificação do estado de conservação seja efetuada por pessoas treinadas.", "D": "fornecer um registro documental do local de um ob jeto quando esse objeto não se encontra no seu local habitual.", "E": "permitir o uso de objetos por usuários internos e exter nos para fins de pesquisa, exposição e operação."}'::jsonb,'A','A alternativa A é a correta: “cobrir a lacuna entre o conteúdo da documentação de coleções on-line e o conhecimento e a interpretação dos objetos pelos usuários, adicionando camadas e conectando termos a classificações institucionais.”. Tema: Normas Regulamentadoras - NRs (Museologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Museologia','Poderes da República','De acordo com o Decreto no 8.124, de 17 de outubro de 2013, dentre as competências do Instituto Brasileiro de Museus,
IBRAM, inclui-se a de regular, de coordenar e de manter atualizado para consulta o Registro de Museus, RM, o Cadastro
Nacional de Museus, CNM, o Inventário Nacional dos Bens Culturais Musealizados, INBCM, e o Cadastro Nacional de
Bens Culturais Musealizados Desaparecidos, CBMD.
Associe esses instrumentos às suas respectivas principais características.
I
- RM
II - CNM
III - INBCM
IV - CBMD
P - Instrumento de inserção de dados sistematizados e atualizados sobre bens que integram os acer
vos museológico, bibliográfico e arquivístico dos museus brasileiros, públicos ou privados, para fins
de identificação, acautelamento e preservação.
Q - Instrumento para estimular a formalização dos museus, a partir do acompanhamento das dinâmi
cas de criação, fusão, incorporação, cisão ou extinção de museus.
R - Integra uma estratégia brasileira para prevenção e combate ao tráfico ilícito de bens culturais,
devendo ser constituído obrigatoriamente por informações fornecidas pelos museus públicos do
Poder Executivo federal e a título de cooperação por informações fornecidas pelos demais museus
e pelos proprietários de bem declarado de interesse público.
S - Instrumento utilizado para mapeamento sobre a diversidade museal brasileira e compartilhamento
de informações autodeclaradas das instituições, não se constituindo, porém, em uma obrigação
legal.
T - Instrumento de inserção de dados atualizados de mapeamento de diversidade dos acervos muse
ológicos para o combate ao tráfico de bens culturais e também para o compartilhamento de infor
mações entre os demais museus.','{"A": "I - P ; II - R ; III - S ; IV - Q", "B": "I - R ; II - S ; III - P ; IV - Q", "C": "I - T ; II - P ; III - S ; IV - R", "D": "I - Q ; II - S ; III - P ; IV - R", "E": "I - P ; II - S ; III - R ; IV - T"}'::jsonb,'D','A alternativa D é a correta: “I - Q ; II - S ; III - P ; IV - R”. Tema: Poderes da República (Museologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Universitário - Psicólogo','CESGRANRIO','Universidade do Estado de Mato Grosso (UNEMAT)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/105097/cesgranrio-2024-unemat-psicologo-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 20/03/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/105097/cesgranrio-2024-unemat-psicologo-gabarito.pdf','superior','Educação','Centro-Oeste' from (values
('Psicologia','Psicologia organizacional','O Escitalopram, disponível com os nomes comerciais de
Laxapro, Reconter, Exodus, dentre outros, é uma subs
tância da classe dos','{"A": "benzodiazepínicos", "B": "antidepressivos tricíclicos", "C": "inibidores da monoamina oxidase", "D": "inibidores seletivos da recaptação de serotonina", "E": "inibidores da recaptação de serotonina e noradrenali na (duais)"}'::jsonb,'D','A alternativa D é a correta: “inibidores seletivos da recaptação de serotonina”. Tema: Psicologia organizacional (Psicologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Psicologia','Normas Regulamentadoras - NRs','A partir da Psicologia Social crítica, do final do século XX,
os processos grupais passam a ser compreendidos como
projetos, um eterno “vir a ser”, constituídos em uma ten
são entre serialidade e totalidade (Lapassade, 1982). Há
uma ameaça constante de dissolução do grupo e de volta
à serialidade, em que cada integrante assume e afirma
sua individualidade, sendo mais um na presença dos de
mais. Ao mesmo tempo, há uma busca pela totalidade,
em que cada um dos integrantes participa com os demais,
introjeta-os e dá sentido à relação estabelecida, afirman
do-se e assumindo a totalidade do grupo. Nesse sentido,
a metodologia dos grupos operativos de Enrique Pichon
-Riviere contribuiu para o trabalho de grupos, explicitan
do seus modos de funcionamento e permitindo que todos
elaborem sobre a experiência coletivamente.
O conceito que fundamenta o funcionamento dos grupos
operativos é o de Esquemas Conceituais Referenciais
Operativos (ECROS), que é definido como','{"A": "relações de aproximação e afastamento entre as re des de preferência e de rejeição, nos grupos e na co munidade.", "B": "valores, crenças, medos e fantasias de cada um dos que estão em contato quando se está agindo em grupo.", "C": "situação de forças no espaço vital, entendendo este como totalidade dos fatos que determinam o comporta mento de um indivíduo em um determinado momento.", "D": "a alteração da mente individual, um predomínio da emoção sobre a razão e um papel central do incons ciente coletivo nas ações dos indivíduos que são to talmente direcionados por meio da sugestão do líder e do contágio rápido.", "E": "a existência de um propósito comum, o reconheci mento comum dos limites de cada membro, a distin ção entre os subgrupos internos e a valorização dos membros individualmente por suas contribuições ao grupo."}'::jsonb,'B','A alternativa B é a correta: “valores, crenças, medos e fantasias de cada um dos que estão em contato quando se está agindo em grupo.”. Tema: Normas Regulamentadoras - NRs (Psicologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Psicologia','Psicologia organizacional','Dentre as fontes de adoecimento psíquico no trabalho
elencadas por Christophe Dejours, estão a','{"A": "pressão para realizar trabalhos mal feitos e a rigidez dos modos operatórios definidos pela organização de trabalho.", "B": "inexistência de programas de qualidade de vida e de remuneração por desempenho.", "C": "ausência de hierarquia de controle estrita e de metas de desempenho explícitas.", "D": "falta de reconhecimento e a inexistência de planos de benefícios para os empregados.", "E": "pressão para o cumprimento de metas e a inexistên cia de plano de saúde para os empregados."}'::jsonb,'A','A alternativa A é a correta: “pressão para realizar trabalhos mal feitos e a rigidez dos modos operatórios definidos pela organização de trabalho.”. Tema: Psicologia organizacional (Psicologia); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Universitário - Publicitário','CESGRANRIO','Universidade do Estado de Mato Grosso (UNEMAT)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/105096/cesgranrio-2024-unemat-publicitario-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 20/03/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/105096/cesgranrio-2024-unemat-publicitario-gabarito.pdf','superior','Educação','Centro-Oeste' from (values
('Comunicação Social','Comunicação e marketing','O modelo teórico da virtualização propõe reflexões sobre
três diferentes momentos da história da comunicação,
tendo em vista o comportamento social diante das mu
danças tecnológicas. A descrição de um momento em que
se perde a referência do real, popularizando-se o uso de
simulações e questionando-se os conceitos de verdade
e memória, aponta para um tempo acelerado, imediato,
instantâneo.
Seguindo esse raciocínio, esse tempo pode ser entendido
como','{"A": "linear", "B": "pontual", "C": "cíclico", "D": "histórico", "E": "narrativo"}'::jsonb,'B','A alternativa B é a correta: “pontual”. Tema: Comunicação e marketing (Comunicação Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Comunicação Social','Comunicação e marketing','Em uma estratégia de publicidade digital focada na gera
ção de leads de alta qualidade, qual métrica é mais rele
vante para avaliar o envolvimento do público-alvo com os
conteúdos promocionais?','{"A": "Alcance orgânico", "B": "Fontes de tráfego", "C": "Taxa de conversão", "D": "Taxa de impressões", "E": "Taxa de rejeição"}'::jsonb,'C','A alternativa C é a correta: “Taxa de conversão”. Tema: Comunicação e marketing (Comunicação Social); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Universitário - Químico','CESGRANRIO','Universidade do Estado de Mato Grosso (UNEMAT)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/105095/cesgranrio-2024-unemat-quimico-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 20/03/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/105095/cesgranrio-2024-unemat-quimico-gabarito.pdf','superior','Educação','Centro-Oeste' from (values
('Química','Normas Regulamentadoras - NRs','O níquel é um elemento de transição cujo principal íon é
o Ni2+.
As configurações eletrônicas do átomo de níquel no esta
do fundamental e do íon Ni2+ correspondem, respectiva
mente, a','{"A": "[Ar] 4s2 3d8 e [Ar] 3d8", "B": "[Ar] 4s2 3d8 e [Ar] 4s2 3d6", "C": "[Ar] 4s2 3d8 e [Ar] 3d6", "D": "[Ar] 3d10 e [Ar] 3d8", "E": "[Ar] 3d10 e [Ar] 4s2 3d6"}'::jsonb,'A','A alternativa A é a correta: “[Ar] 4s2 3d8 e [Ar] 3d8”. Tema: Normas Regulamentadoras - NRs (Química); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Química','Química geral','A coluna de Vigreux é adequada para ser utilizada na se
guinte técnica de separação de misturas:','{"A": "hidrodestilação", "B": "separação por decantação", "C": "destilação fracionada", "D": "destilação simples", "E": "cromatografia líquida em coluna"}'::jsonb,'C','A alternativa C é a correta: “destilação fracionada”. Tema: Química geral (Química); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Analista Administrativo (conhecimentos gerais)','Cebraspe','Agência Nacional de Mineração (ANM)',2025,enunciado,alternativas,gabarito,explicacao,'certo_errado','Prova oficial Cebraspe: https://cdn.cebraspe.org.br/concursos/anm_24/arquivos/038_ANM_CG1_01.pdf | Gabarito oficial definitivo Cebraspe: https://cdn.cebraspe.org.br/concursos/anm_24/arquivos/Gab_Definitivo_038_ANM_CG1_01.pdf','superior','Administrativa','Nacional' from (values
('Administração Geral','Gestão de processos','Com base na Lei n.º 13.575/2017 e no Decreto n.º 9.587/2018, julgue os itens a seguir. Suponha que, após fiscalização realizada pela ANM e conclusão de processo administrativo sancionatório, tenha sido constatado que determinada empresa de mineração realizava lavra ilegal, tendo sido apreendidos os equipamentos e as substâncias minerais dela provenientes. Nessa situação, é permitido à ANM, amparada em resolução aprovada por sua Diretoria Colegiada, celebrar termo de ajustamento de conduta com vistas a autorizar que a infratora promova a venda dos bens apreendidos e reverta integralmente o valor da venda à ANM.','{"C": "Certo", "E": "Errado"}'::jsonb,'C','O item está certo, conforme o gabarito oficial definitivo, no tema gestão de processos.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
