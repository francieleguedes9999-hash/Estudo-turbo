insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2022,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2022 (aplicação regular, 2º dia, questão 146): https://download.inep.gov.br/enem/provas_e_gabaritos/2022_PV_impresso_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2022_GB_impresso_D2_CD5.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Porcentagem e matemática financeira','Uma pessoa precisa contratar um operário para fazer um serviço em sua casa. Para isso, ela postou um anúncio em uma rede social.
Cinco pessoas responderam informando preços por hora trabalhada, gasto diário com transporte e tempo necessário para conclusão do serviço, conforme valores apresentados no quadro.
Preço por
Preço do transporte
Tempo até conclusão
Operário
hora (real)
(real)
(hora)
I 120 0,00 8
II 180 0,00 6
III 170 20,00 6
IV 110 10,00 9
V 110 0,00 10
Se a pessoa pretende gastar o mínimo possível com essa contratação, irá contratar o operário','{"A": "A I.", "B": "B II.", "C": "C III.", "D": "D IV.", "E": "E V."}'::jsonb,'A','Alternativa A: A I. Porcentagem é uma razão de denominador 100 aplicada sobre o valor de referência.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2022,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2022 (reaplicação/PPL, 2º dia, questão 167): https://download.inep.gov.br/enem/provas_e_gabaritos/2022_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2022_GB_reaplicacao_PPL_D2_CD5.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Números e operações','Uma família decidiu comprar um aparelho condicionador de ar usando como critério de escolha seu consumo mensal de energia. Suponha que o valor de 1 kWh da conta de energia elétrica dessa família custe R$ 0,58 (impostos incluídos) e que há bandeira tarifária vermelha correspondendo a R$ 0,045 para cada 1 kWh consumido. O uso desse aparelho deve representar um acréscimo mensal na conta de energia elétrica da família de R$ 150,00. O consumo de energia elétrica mensal mais próximo, em quilowatt-hora, que o aparelho deve ter é igual a','{"A": "286.", "B": "280.", "C": "259.", "D": "240.", "E": "146."}'::jsonb,'D','Alternativa D: 240. Operações com números seguem propriedades que permitem simplificar o cálculo.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2022,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2022 (aplicação regular, 2º dia, questão 147): https://download.inep.gov.br/enem/provas_e_gabaritos/2022_PV_impresso_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2022_GB_impresso_D2_CD5.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Números e operações','Uma cozinheira produz docinhos especiais por encomenda. Usando uma receita-base de massa, ela prepara uma porção, com a qual produz 50 docinhos maciços de formato esférico, com 2 cm de diâmetro. Um cliente encomenda 150 desses docinhos, mas pede que cada um tenha formato esférico com 4 cm de diâmetro. A cozinheira pretende preparar o número exato de porções da receita-base de massa necessário para produzir os docinhos dessa encomenda. Quantas porções da receita-base de massa ela deve preparar para atender esse cliente?','{"A": "2", "B": "3", "C": "6", "D": "12", "E": "24"}'::jsonb,'E','Alternativa E: 24. Operações com números seguem propriedades que permitem simplificar o cálculo.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2022,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2022 (aplicação regular, 2º dia, questão 168): https://download.inep.gov.br/enem/provas_e_gabaritos/2022_PV_impresso_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2022_GB_impresso_D2_CD5.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Números e operações','Texto para a questão:
Uma instituição de ensino superior ofereceu vagas em um processo seletivo de acesso a seus cursos. Finalizadas as inscrições, foi divulgada a relação do número de candidatos por vaga em cada um dos cursos oferecidos. Esses dados são apresentados no quadro.
Número de vagas oferecidas
Número de candidatos
Curso
por vaga
Administração 30 6
Ciências Contábeis 40 6
Engenharia Elétrica 50 7
História 30 8
Letras 25 4
Pedagogia 25 5

Qual foi o número total de candidatos inscritos nesse processo seletivo?','{"A": "200", "B": "400", "C": "1 200", "D": "1 235", "E": "7 200"}'::jsonb,'D','Alternativa D: 1 235. Operações com números seguem propriedades que permitem simplificar o cálculo.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2022,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2022 (reaplicação/PPL, 2º dia, questão 177): https://download.inep.gov.br/enem/provas_e_gabaritos/2022_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2022_GB_reaplicacao_PPL_D2_CD5.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Probabilidade e estatística','Três amigos realizaram uma viagem de carro entre duas cidades, num tempo total de 31 horas. Para não fazer paradas, revezaram na direção, de forma que cada um deles dirigisse um terço da quilometragem total. O primeiro, mais prudente, dirigiu a uma velocidade média de 75 quilômetros por hora; o segundo, a uma velocidade média de 90 quilômetros por hora; e o último, mais apressado, dirigiu a uma velocidade média de 100 quilômetros por hora. A distância percorrida por eles, em quilômetros, foi de','{"A": "900.", "B": "2 700.", "C": "2 738.", "D": "2 790.", "E": "8 215."}'::jsonb,'B','Alternativa B: 2 700. Probabilidade é a razão entre casos favoráveis e casos possíveis; média resume um conjunto de dados.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2022,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2022 (reaplicação/PPL, 2º dia, questão 141): https://download.inep.gov.br/enem/provas_e_gabaritos/2022_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2022_GB_reaplicacao_PPL_D2_CD5.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Probabilidade e estatística','Descargas atmosféricas, objetos estranhos e quedas de árvores, entre outros motivos, podem gerar interrupções na rede elétrica. Em certo município, um levantamento realizado pela companhia de fornecimento de energia relacionou, durante 30 dias, o número de interrupções na rede elétrica com o número de dias em que elas ocorreram.
Número de interrupções Número de dias
0 5
1 6
2 6
3 10
4 3
Total 30
A moda e a média diária do número de interrupções são, respectivamente, iguais a','{"A": "3 e 2,0.", "B": "3 e 2,4.", "C": "3 e 6,0.", "D": "10 e 2,0.", "E": "10 e 2,4."}'::jsonb,'A','Alternativa A: 3 e 2,0. Probabilidade é a razão entre casos favoráveis e casos possíveis; média resume um conjunto de dados.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2022,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2022 (reaplicação/PPL, 2º dia, questão 158): https://download.inep.gov.br/enem/provas_e_gabaritos/2022_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2022_GB_reaplicacao_PPL_D2_CD5.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Números e operações','Toda a iluminação de um escritório é feita utilizando-se 40 lâmpadas incandescentes que produzem 600 lúmens (lúmen = unidade de energia luminosa) cada. O gerente planeja reestruturar o sistema de iluminação desse escritório, utilizando somente lâmpadas fluorescentes que produzem 1 600 lúmens, para aumentar a quantidade de energia luminosa em 50%. Para alcançar seu objetivo, a quantidade mínima de lâmpadas fluorescentes que o gerente desse escritório deverá instalar é','{"A": "10.", "B": "14.", "C": "15.", "D": "16.", "E": "23."}'::jsonb,'E','Alternativa E: 23. Operações com números seguem propriedades que permitem simplificar o cálculo.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2022,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2022 (reaplicação/PPL, 2º dia, questão 137): https://download.inep.gov.br/enem/provas_e_gabaritos/2022_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2022_GB_reaplicacao_PPL_D2_CD5.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Funções e gráficos','As hemácias são células sanguíneas responsáveis pelo transporte de uma substância chamada hemoglobina, a qual tem a função de levar oxigênio dos pulmões para os tecidos. Hemácias normais têm diâmetro médio de 7,8 x 10 - 6 metros.
GUYTON, A. C.; HALL, J. E. Tratado de fisiologia médica.
Rio de Janeiro: Elsevier, 2006 (adaptado).
O diâmetro médio dessas hemácias, em metros, é
representado pela razão 78, em que d é igual a
d','{"A": "10 000.", "B": "100 000.", "C": "1 000 000.", "D": "10 000 000.", "E": "100 000 000."}'::jsonb,'D','Alternativa D: 10 000 000. Uma função relaciona cada valor de entrada a um único valor de saída.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2022,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2022 (aplicação regular, 2º dia, questão 152): https://download.inep.gov.br/enem/provas_e_gabaritos/2022_PV_impresso_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2022_GB_impresso_D2_CD5.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Probabilidade e estatística','A World Series é a decisão do campeonato norte-americano de beisebol. Os dois times que chegam a essa fase jogam, entre si, até sete partidas. O primeiro desses times que completar quatro vitórias é declarado campeão. Considere que, em todas as partidas, a probabilidade de qualquer um dos dois times vencer é sempre 1 2. Qual é a probabilidade de o time campeão ser aquele que venceu a primeira partida da World Series?','{"A": "35 64", "B": "40 64", "C": "42 64", "D": "44 64", "E": "52 64"}'::jsonb,'C','Alternativa C: 42 64. Probabilidade é a razão entre casos favoráveis e casos possíveis; média resume um conjunto de dados.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'ENEM','INEP','ENEM',2022,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial INEP ENEM 2022 (reaplicação/PPL, 2º dia, questão 174): https://download.inep.gov.br/enem/provas_e_gabaritos/2022_PV_reaplicacao_PPL_D2_CD5.pdf | Gabarito oficial INEP: https://download.inep.gov.br/enem/provas_e_gabaritos/2022_GB_reaplicacao_PPL_D2_CD5.pdf | Prova completa','medio','ENEM','Nacional' from (values
('Matemática','Geometria plana','Um túnel viário de uma única via possui a entrada na forma de um triângulo equilátero de lado 6 m. O motorista de um caminhão com 3 m de largura deve decidir se passa por esse túnel ou se toma um caminho mais longo. Para decidir, o motorista calcula a altura que esse caminhão deveria ter para tangenciar a entrada do túnel. Considere o caminhão como um paralelepípedo reto. Essa altura, em metro, é','{"A": "3", "B": "3 2", "C": "3 3", "D": "3 2 2", "E": "3 3 2 V I 400 m 300 m 50 m II"}'::jsonb,'E','Alternativa E: 3 3 2 V I 400 m 300 m 50 m II. Na geometria plana, áreas e perímetros dependem das medidas e das propriedades das figuras.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
