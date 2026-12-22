insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Engenheiro Civil','CESGRANRIO','Caixa Econômica Federal',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/145285/cesgranrio-2026-caixa-engenheiro-civil-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 19/02/2026 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/145285/cesgranrio-2026-caixa-engenheiro-civil-gabarito.pdf','superior','Bancária','Nacional' from (values
('Engenharia Civil','Engenharia civil','Considere uma obra com Bonificação e Despesas Indire
tas (BDI) de 40% e Custo Direto (CD) de R$ 1,2 milhão.
Sabe-se que o Preço de Venda da obra representa a soma
do Custo Direto mais o Custo Indireto (CI) mais o Lucro e
que o BDI é a soma dos Custos Indiretos mais o Lucro. O
Lucro inicial (L) projetado era de 37,5% do BDI. Devido ao
aumento inesperado dos Custos Indiretos em R$ 80 mil, a
construtora reduziu o Lucro, para manter o BDI.
Nessa nova condição, o valor do Lucro, em reais, passou
a ser','{"A": "100 mil", "B": "112 mil", "C": "180 mil", "D": "220 mil", "E": "400 mil"}'::jsonb,'A','A alternativa A é a correta: “100 mil”. Tema: Engenharia civil (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Gestão de projetos','Uma empresa está desenvolvendo o projeto de um empreendimento que envolve a implantação de painéis solares, os
quais serão instalados em terra indígena situada exclusivamente em um determinado município.
Para o licenciamento ambiental, a equipe de desenvolvimento pesquisou a legislação pertinente e constatou que, nessas
condições, o licenciamento ambiental caberá ao(à)','{"A": "Município, apenas", "B": "Estado, apenas", "C": "União, apenas", "D": "Município e à União, apenas", "E": "Município, ao Estado e à União"}'::jsonb,'C','A alternativa C é a correta: “União, apenas”. Tema: Gestão de projetos (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Artes e cultura','Na realização de uma inspeção em um edifício comer
cial, o engenheiro responsável encontrou as seguintes
anomalias:
1 - infiltração por má execução do rufo no telhado;
2 - entupimento na tubulação de esgoto do primeiro pa
vimento por inclinação insuficiente;
3 - degradação da pintura da fachada frontal por radia
ção solar intensa; e
4 - pilares da garagem com armaduras expostas por im
pacto de automóveis.
Na elaboração do laudo técnico de inspeção, seguindo
a norma da ABNT que versa sobre inspeção predial, ele
classificou essas anomalias, respectivamente, como','{"A": "endógena, exógena, endógena e exógena", "B": "endógena, endógena, exógena e exógena", "C": "endógena, funcional, exógena e funcional", "D": "exógena, exógena, endógena e endógena", "E": "exógena, funcional, exógena e funcional"}'::jsonb,'B','A alternativa B é a correta: “endógena, endógena, exógena e exógena”. Tema: Artes e cultura (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Engenharia civil','Um certo serviço realizado na implantação de uma rodovia
estaqueada a cada 20 metros é medido pelo comprimento
realizado. Na medição do serviço, apresentada pelo con
tratado, consta a cobrança referente a 720 metros de ser
viço executado. Para liberar o pagamento, o engenheiro
verificou o serviço, e observou que ele foi realizado entre
as estacas 20+10m e 53+2m.
O engenheiro concluiu que a medida cobrada está','{"A": "menor que o serviço executado, ou seja, 870 m.", "B": "menor que o serviço executado, ou seja, 1.472 m.", "C": "maior que o serviço executado, ou seja, 440 m.", "D": "maior que o serviço executado, ou seja, 652 m.", "E": "exatamente igual ao serviço executado."}'::jsonb,'D','A alternativa D é a correta: “maior que o serviço executado, ou seja, 652 m.”. Tema: Engenharia civil (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Artes e cultura','Um engenheiro foi designado para, como responsável
por equipe técnica, realizar a vistoria da estrutura de uma
ponte sobre o mar. Nessa vistoria, deveria ser verificado o
estado das patologias que aconteceram nos pilares des
sa obra de arte. O engenheiro explicou à equipe que um
requisito para iniciar os trabalhos é conhecer as normas
que o caso requer, como as da ABNT. Dentre essas nor
mas, há uma que trata da durabilidade das estruturas de
concreto, definindo o tipo de agressividade ambiental e o
risco de deterioração desse tipo de estrutura, que recebe
constantemente respingos de maré.
No caso da estrutura dessa ponte sobre o mar, o tipo de
agressividade a que ela está exposta e o seu risco de de
terioração são, respectivamente,','{"A": "muito forte e elevado", "B": "forte e pequeno", "C": "forte e insignificante", "D": "moderada e grande", "E": "moderada e insignificante"}'::jsonb,'A','A alternativa A é a correta: “muito forte e elevado”. Tema: Artes e cultura (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Banco de dados','Para o controle de insumos em um canteiro de obras, o engenheiro de suprimentos utiliza um banco de dados relacional
chamado OBRA, que já está instalado e ativo. Uma das tabelas desse banco, chamada MATERIAIS, já foi criada e está
preenchida com três campos: material, categoria e preco. O engenheiro deseja listar o material e o preço de todos os ma
teriais cuja categoria seja AÇO, a fim de analisar os custos dos insumos utilizados na estrutura da obra.
Qual comando SQL ele deve utilizar para obter essa lista?','{"A": "SELECT categoria, preco FROM MATERIAIS WHERE material = ''AÇO'';", "B": "SELECT MATERIAIS, preco WHERE categoria = ''AÇO'';", "C": "SELECT MATERIAIS, preco FROM material WHERE categoria = ''AÇO'';", "D": "SELECT material, preco FROM MATERIAIS;", "E": "SELECT material, preco FROM MATERIAIS WHERE categoria = ''AÇO'';"}'::jsonb,'E','A alternativa E é a correta: “SELECT material, preco FROM MATERIAIS WHERE categoria = ''AÇO'';”. Tema: Banco de dados (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Engenharia civil','Uma engenheira está iniciando seus trabalhos no setor de
Avaliação de Bens, mais diretamente na área de Empre
endimentos. Seu gerente pediu que ela estudasse sobre o
risco decorrente de mudanças de legislação que possam
afetar empreendimentos, inclusive no que se refere à tri
butação.
Para atender ao solicitado pelo gerente, a engenheira
deve estudar, na NBR 14.653-4:2002, sobre risco','{"A": "legal", "B": "financeiro", "C": "de operação", "D": "de implantação", "E": "de mercado setorial"}'::jsonb,'A','A alternativa A é a correta: “legal”. Tema: Engenharia civil (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Civil','Engenharia civil','Um agente financeiro está analisando o caso de uma
construtora que acabou de concluir três obras e está
pleiteando um reajuste, por motivos do aumento de pre
ços dos insumos utilizados nas obras. O contrato firmado
permite essa negociação até um percentual máximo de
10% do valor contratual total das 3 obras. O setor de
orçamentos desse agente ficou responsável por analisar
os valores e balizar a resposta sobre o pleito da cons
trutora. As obras denominadas OB1, OB2 e OB3 foram
contratadas respectivamente por R$ 100 mil, R$ 180 mil
e R$ 220 mil. O pleito da construtora foi de mais 9%
na OB1, 10% na OB2 e 15% na OB3.
Após analisar o pleito da construtora, o agente financeiro
concluiu que o reajuste é','{"A": "viável, pois o valor solicitado está ultrapassando ape nas 8,4% do previsto no contrato.", "B": "viável, pois o valor do reajuste solicitado é R$ 33 mil e está dentro do limite previsto.", "C": "inviável, pois o valor do reajuste solicitado ultrapassa em R$ 1 mil o valor máximo admitido.", "D": "inviável, pois o valor do reajuste solicitado representa 12% do total e ultrapassa o percentual máximo admi tido.", "E": "inviável, pois o valor do reajuste solicitado vale R$ 7 mil além do previsto e ultrapassa o valor máximo admi tido."}'::jsonb,'D','A alternativa D é a correta: “inviável, pois o valor do reajuste solicitado representa 12% do total e ultrapassa o percentual máximo admi tido.”. Tema: Engenharia civil (Engenharia Civil); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Engenheiro Eletricista','CESGRANRIO','Caixa Econômica Federal',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/145283/cesgranrio-2026-caixa-engenheiro-eletricista-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 19/02/2026 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/145283/cesgranrio-2026-caixa-engenheiro-eletricista-gabarito.pdf','superior','Bancária','Nacional' from (values
('Engenharia Elétrica','Engenharia elétrica','O modelo de um sistema linear de 2a ordem, no domínio
de Laplace, é representado por uma função de transfe
rência G(s) que liga a entrada x(t), cuja Transformada de
Laplace (TL) é X(s), a uma saída y(t), cuja TL é Y(s), dada
por:
G s
Y s
X s
s
s
( )
( )
( )
O
O
25
12
100
2
1
1
Considere a aplicação de um degrau unitário, como sinal
temporal na entrada desse sistema x(t) = u(t).
A resposta temporal na saída será oscilatória e com fre
quência natural amortecida (wd), em rad/s, igual a','{"A": "10,0", "B": "9,5", "C": "8,0", "D": "5,0", "E": "4,5"}'::jsonb,'C','A alternativa C é a correta: “8,0”. Tema: Engenharia elétrica (Engenharia Elétrica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Elétrica','Atendimento e vendas','O gerenciamento de projetos consiste na aplicação de co
nhecimentos, habilidades, ferramentas e técnicas às ati
vidades do projeto, de maneira a atender aos seus requi
sitos, segundo definição dada pelo Project Management
Institute (PMI).
Um objetivo do gerenciamento de projetos é','{"A": "definir a estrutura organizacional permanente da em presa.", "B": "garantir o sucesso absoluto dos projetos.", "C": "eliminar todos os riscos envolvidos durante a execu ção dos projetos.", "D": "padronizar um método de trabalho, garantindo que seja rigidamente seguido para alcançar bons resulta dos com consistência.", "E": "gerar valor para o cliente e para as partes interessa das do projeto."}'::jsonb,'E','A alternativa E é a correta: “gerar valor para o cliente e para as partes interessa das do projeto.”. Tema: Atendimento e vendas (Engenharia Elétrica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
