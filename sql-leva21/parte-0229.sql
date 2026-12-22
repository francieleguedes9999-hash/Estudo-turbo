insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Agente Universitário - Técnico Administrativo do Ensino Superior','CESGRANRIO','Universidade do Estado de Mato Grosso (UNEMAT)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/105091/cesgranrio-2024-unemat-tecnico-administrativo-do-ensino-superior-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas listadas)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/105091/cesgranrio-2024-unemat-tecnico-administrativo-do-ensino-superior-gabarito.pdf','medio','Educação','Centro-Oeste' from (values
('Administração Geral','Artes e cultura','Na observação das relações interpessoais de colabora
dores de uma universidade, identificou-se que a ordem
social política entre os indivíduos ou grupos é vaga e su
jeita a questionamentos. Nesse contexto, se as relações
de poder são inequívocas e estáveis e se são aceitas por
todas as partes como válidas, o conflito será substituído
pelo recurso à autoridade, e as diferenças serão resolvi
das em favor dos mais poderosos. Somente uma parte,
cujo poder seja incerto, se arriscará a recorrer ao conflito
em lugar de recorrer ao poder e à autoridade.
Essa situação ilustra uma possível condição que estimula
um conflito, denominada','{"A": "interdependência agrupada", "B": "interdependência recíproca", "C": "pensamento grupal", "D": "indeterminismo político", "E": "divergência"}'::jsonb,'D','A alternativa D é a correta: “indeterminismo político”. Tema: Artes e cultura (Administração); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Agente Universitário - Técnico em Agropecuária','CESGRANRIO','Universidade do Estado de Mato Grosso (UNEMAT)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/105087/cesgranrio-2024-unemat-tecnico-em-agropecuaria-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 20/03/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/105087/cesgranrio-2024-unemat-tecnico-em-agropecuaria-gabarito.pdf','medio','Educação','Centro-Oeste' from (values
('Agropecuária','Agropecuária','A agricultura orgânica é uma forma de agricultura que
procura atuar em equilíbrio com a natureza, produzindo
alimentos e produtos sadios e ecologicamente sustentá
veis, sendo, portanto, um sistema de produção agrícola
de base agroecológica.
Uma prática de produção referente a esse sistema é o(a)','{"A": "emprego de técnicas de monocultivo, evitando os sis temas de consórcio de plantas.", "B": "uso da matéria orgânica como base da adubação, po dendo suplementar com biofertilizantes.", "C": "preparo do solo, com o uso contínuo de subsolagem para descompactação.", "D": "eliminação de todas as ervas espontâneas presentes na cultura.", "E": "adoção de menor diversificação das culturas, como medida de prevenção ao aparecimento de pragas."}'::jsonb,'B','A alternativa B é a correta: “uso da matéria orgânica como base da adubação, po dendo suplementar com biofertilizantes.”. Tema: Agropecuária (Agropecuária); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Agropecuária','Engenharia civil','Na propagação de hortaliças, são utilizadas estruturas ve
getais que possuem características próprias, recomenda
das para determinadas culturas.
São, respectivamente, estruturas vegetais apropriadas
para a propagação da batata doce, do inhame e da man
dioquinha salsa:','{"A": "tubérculo, rama e rebento", "B": "rizoma, rebento e tubérculo", "C": "rebento, tubérculo e rama", "D": "rebento, rama e rizoma", "E": "rama, rizoma e rebento"}'::jsonb,'E','A alternativa E é a correta: “rama, rizoma e rebento”. Tema: Engenharia civil (Agropecuária); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Agente Universitário - Técnico em Enfermagem','CESGRANRIO','Universidade do Estado de Mato Grosso (UNEMAT)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/105088/cesgranrio-2024-unemat-tecnico-em-enfermagem-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 20/03/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/105088/cesgranrio-2024-unemat-tecnico-em-enfermagem-gabarito.pdf','medio','Educação','Centro-Oeste' from (values
('Enfermagem','Direitos e garantias fundamentais','O Sistema Único de Saúde, SUS, é um dos maiores e
mais complexos sistemas de saúde pública do mundo. A
atual Constituição Federal preconiza o acesso universal
ao SUS, sem discriminação, e a atenção integral à saúde
como um direito de todos os brasileiros.
De acordo com a Lei Orgânica da Saúde, constitui o Sis
tema Único de Saúde o conjunto de','{"A": "serviços hospitalares prestados na rede básica e em institutos de referência nacional em saúde de institui ções públicas federais, estaduais e municipais.", "B": "serviços de atenção básica à saúde prestados em instituições públicas federais, estaduais e municipais, não incluídos os de odontologia especializada, oferta dos nas instituições conveniadas.", "C": "ações e serviços de saúde prestados por órgãos e ins tituições públicas federais, estaduais e municipais, da Administração direta e indireta e das fundações man tidas pelo Poder Público.", "D": "ações e serviços de saúde prestados por unidades de média e de alta complexidade em instituições públicas federais, estaduais e municipais da Administração di reta.", "E": "ações e serviços de saúde prestados por órgãos e instituições públicas federais, estaduais e municipais, não incluídos os de pesquisa e os de produção de in sumos e de medicamentos."}'::jsonb,'C','A alternativa C é a correta: “ações e serviços de saúde prestados por órgãos e ins tituições públicas federais, estaduais e municipais, da Administração direta e indireta e das fundações man tidas pelo Poder Público.”. Tema: Direitos e garantias fundamentais (Enfermagem); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Enfermagem','Assistência social - SUAS','A tuberculose é uma doença contagiosa, provocada pela
bactéria Mycobacterium tuberculosis. A vacina BCG é in
dicada para prevenir as suas formas graves, a Miliar e
a Meníngea, devendo ser aplicada a dose única dessa
vacina o mais precocemente possível, preferencialmente
nas primeiras 12 horas após o nascimento, ainda na ma
ternidade. Considere que um técnico de enfermagem irá
aplicar a vacina BCG, produzida pelo Laboratório Serum
Institute of India, em recém-nascidos de até 11 meses e
29 dias.
Nesse caso, a via de administração e a dose recomenda
da são, respectivamente,','{"A": "subcutânea e 0,1 mL", "B": "subcutânea e 0,05 mL", "C": "intradérmica e 0,1 mL", "D": "intradérmica e 0,05 mL", "E": "intramuscular e 0,05 mL"}'::jsonb,'D','A alternativa D é a correta: “intradérmica e 0,05 mL”. Tema: Assistência social - SUAS (Enfermagem); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Enfermagem','Normas Regulamentadoras - NRs','A hipertensão arterial sistêmica, HAS, é considerada uma
das principais causas de cardiopatia hipertensiva, além
de ser também um fator de risco para o desenvolvimento
de doenças resultantes da aterosclerose e da trombose.
Para controle e tratamento da HAS, o Ministério da Saúde
recomenda o rastreamento, que pode ser realizado nas
Unidades Básicas de Saúde, UBS, e que consiste em afe
rir a pressão arterial, PA, de','{"A": "todo adulto com 40 anos ou mais de idade que não tiver registro no prontuário de, ao menos, uma verifi cação da PA nos últimos dois anos.", "B": "todo adulto com 35 anos ou mais de idade que não tiver registro no prontuário de, ao menos, uma verifi cação da PA nos últimos dois anos.", "C": "todo adulto com 35 anos ou mais de idade que não tiver registro no prontuário de, ao menos, uma verifi cação da PA nos últimos cinco anos.", "D": "todo adulto com 18 anos ou mais de idade que não tiver registro no prontuário de, ao menos, uma verifi cação da PA nos últimos dois anos.", "E": "todo adulto com 18 anos ou mais de idade que não tiver registro no prontuário de, ao menos, uma verifi cação da PA nos últimos cinco anos."}'::jsonb,'D','A alternativa D é a correta: “todo adulto com 18 anos ou mais de idade que não tiver registro no prontuário de, ao menos, uma verifi cação da PA nos últimos dois anos.”. Tema: Normas Regulamentadoras - NRs (Enfermagem); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Enfermagem','Fundamentos de enfermagem','A cânula nasal é utilizada quando o paciente necessita de
concentração baixa a média de oxigênio, situação em que
a precisão não é essencial.
A cânula nasal apresenta como desvantagens','{"A": "ser pesada e volumosa.", "B": "ser desconfortável e causar calor facial no paciente.", "C": "causar ressecamento de mucosa e ter FiO2 variável.", "D": "ter de ser removida durante as refeições e ser onero sa para o paciente.", "E": "requerer intervenção cirúrgica para instalação e preci sar de limpeza diária."}'::jsonb,'C','A alternativa C é a correta: “causar ressecamento de mucosa e ter FiO2 variável.”. Tema: Fundamentos de enfermagem (Enfermagem); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Agente Universitário - Técnico em Laboratório','CESGRANRIO','Universidade do Estado de Mato Grosso (UNEMAT)',2024,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/105085/cesgranrio-2024-unemat-tecnico-em-laboratorio-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 20/03/2024 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/105085/cesgranrio-2024-unemat-tecnico-em-laboratorio-gabarito.pdf','medio','Educação','Centro-Oeste' from (values
('História','Ética e compliance','Áreas Protegidas são instrumentos eficazes para res
guardar a integridade dos ecossistemas, a biodiversi
dade e os serviços ambientais associados [...] [e] tam
bém contribui para assegurar o direito de permanência
e a cultura de populações tradicionais e povos indíge
nas previamente existentes.
Disponível em: https://imazon.org.br/areas-protegidas-na-ama
zonia-brasileira-avancos-e-desafios-2/#:~:text=Por%20outro%20
lado%2C%20os%20Estados,%25)%20(ta%20b%20e%20l%20
a%203).&text=A%20cria%C3%A7%C3%A3o%20da%20primei
ra%20Unidade,TO)%2C%20data%20de%201959. Acesso em: 31
dez. 2023.
O(s) principal(is) fator(es) a pressionar(em) o desmata
mento em Mato Grosso é(são):','{"A": "a expansão da agropecuária", "B": "a proliferação de pragas", "C": "a combustão espontânea", "D": "o crescimento das cidades", "E": "os conflitos por terra"}'::jsonb,'A','A alternativa A é a correta: “a expansão da agropecuária”. Tema: Ética e compliance (História); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Legislação','Gestão de projetos','No âmbito do serviço público estadual, transita projeto
para preparação dos servidores para futura aposentado
ria, decorrente da majoração da idade, fruto da melhoria
dos serviços de saúde e do surgimento dos modernos
medicamentos. Essa conjuntura faz surgir pessoas com
mais disposição e maior longevidade, acarretando nor
mas de proteção a essa categoria de cidadãos.
Nos termos da Lei no 10.741/2003, o envelhecimento é
um direito','{"A": "peculiar, e sua proteção, um direito individual", "B": "personalíssimo, e sua proteção, um direito social", "C": "potestativo, e sua proteção, um direito coletivo", "D": "reconhecível, e sua proteção, um direito projetado", "E": "moderno, e sua proteção, um direito futuro"}'::jsonb,'B','A alternativa B é a correta: “personalíssimo, e sua proteção, um direito social”. Tema: Gestão de projetos (Legislação); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Legislação','Legislação educacional - LDB','Tomando por base o que está estabelecido no art. 43
da Lei no 9.394/1996, Lei de Diretrizes e Bases da Edu
cação Nacional, o ensino superior tem, entre outras, a
finalidade de','{"A": "desenvolver integralmente o estudante, especialmen te em seus aspectos físico e social.", "B": "desenvolver a compreensão do sistema político e eco nômico.", "C": "consolidar os conhecimentos adquiridos no ensino fundamental.", "D": "estimular a permanência do trabalhador na instituição de ensino.", "E": "promover a extensão, visando à difusão da pesquisa científica e tecnológica geradas na instituição."}'::jsonb,'E','A alternativa E é a correta: “promover a extensão, visando à difusão da pesquisa científica e tecnológica geradas na instituição.”. Tema: Legislação educacional - LDB (Legislação); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
